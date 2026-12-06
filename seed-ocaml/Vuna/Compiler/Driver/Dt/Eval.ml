open Vuna_runtime
type t_PreparedTestEntry = { f_PreparedTestEntry_pteKind : string; f_PreparedTestEntry_pteOutput : string; f_PreparedTestEntry_pteParts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_PreparedTestEntry_pteIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_PreparedTestEntry_pteChecked : Driver_dDt_dCheck.t_CheckedPackage }

# 42 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalFile = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u8 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u9 : string) -> (Obj.repr ((fun (dtb_u_u14 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u17 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u1) dtb_u_u2) dtb_u_u3) dtb_u_u8) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u9))) dtb_u_u14) in (let dtb_u_u19 = (match dtb_u_u17 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u21) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u21))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u22) -> (let dtb_u_u23 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u24 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u25 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u24) dtb_u_u23) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u25)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u19))))))

# 42 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u17 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u19 = (match dtb_u_u17 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u21) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u21))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u22) -> (let dtb_u_u23 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u24 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u25 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u24) dtb_u_u23) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u25)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u19)))

# 59 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExpr = (fun (dtb_u_u26 : string) (dtb_u_u27 : string) (dtb_u_u28 : string) (dtb_u_u33 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u43 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect dtb_u_u26) dtb_u_u27) dtb_u_u28) dtb_u_u33) dtb_u_u34) dtb_u_u35) dtb_u_u40) in (let dtb_u_u45 = (match dtb_u_u43 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u47) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u47))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u48) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u48)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u48))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u45))))))

# 59 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u43 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u45 = (match dtb_u_u43 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u47) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u47))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u48) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u48)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u48))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u45)))

# 72 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u49 : string) (dtb_u_u50 : string) (dtb_u_u51 : string) (dtb_u_u56 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u57 : string) (dtb_u_u58 : string) -> (Obj.repr ((fun (dtb_u_u63 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u66 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect dtb_u_u49) dtb_u_u50) dtb_u_u51) dtb_u_u56) dtb_u_u57) dtb_u_u58) dtb_u_u63) in (let dtb_u_u68 = (match dtb_u_u66 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u70) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u70))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u71)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u68))))))

# 72 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u66 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u68 = (match dtb_u_u66 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u70) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u70))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u71)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u68)))

# 83 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u72 : string) (dtb_u_u73 : string) (dtb_u_u74 : string) (dtb_u_u75 : string) (dtb_u_u76 : string) (dtb_u_u83 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u84 : string) (dtb_u_u85 : string) (dtb_u_u86 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u87 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u92 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u95 = (((((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect dtb_u_u72) dtb_u_u73) dtb_u_u74) dtb_u_u75) dtb_u_u76) dtb_u_u83) dtb_u_u84) dtb_u_u85) dtb_u_u86) dtb_u_u87) dtb_u_u92) in (let dtb_u_u97 = (match dtb_u_u95 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u99) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u99))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u100) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u100))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u100))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u101) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u101))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u102) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u102; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u100) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u97))))))

# 83 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u95 = (((((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u97 = (match dtb_u_u95 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u99) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u99))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u100) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u100))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u100))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u101) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u101))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u102) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u102; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u100) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u97)))

# 96 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u103 : string) (dtb_u_u104 : string) (dtb_u_u105 : string) (dtb_u_u106 : string) (dtb_u_u107 : string) (dtb_u_u114 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u115 : string) (dtb_u_u116 : string) (dtb_u_u117 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u118 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u123 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u126 = (((((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect dtb_u_u103) dtb_u_u104) dtb_u_u105) dtb_u_u106) dtb_u_u107) dtb_u_u114) dtb_u_u115) dtb_u_u116) dtb_u_u117) dtb_u_u118) dtb_u_u123) in (let dtb_u_u128 = (match dtb_u_u126 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u130) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u130))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u131) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u131))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u131))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u132) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u132))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u133) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u133; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u131) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u128))))))

# 96 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u126 = (((((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u128 = (match dtb_u_u126 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u130) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u130))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u131) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u131))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u131))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u132) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u132))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u133) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u133; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u131) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u128)))

# 109 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u134 : string) (dtb_u_u135 : string) (dtb_u_u136 : string) (dtb_u_u137 : string) (dtb_u_u138 : string) (dtb_u_u145 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u146 : string) (dtb_u_u147 : string) (dtb_u_u148 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u153 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u156 = ((((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect dtb_u_u134) dtb_u_u135) dtb_u_u136) dtb_u_u137) dtb_u_u138) dtb_u_u145) dtb_u_u146) dtb_u_u147) dtb_u_u148) dtb_u_u153) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u160) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u160))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u161) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u161)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u161))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158))))))

# 109 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u156 = ((((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u158 = (match dtb_u_u156 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u160) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u160))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u161) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u161)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u161))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u158)))

# 119 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u162 : string) (dtb_u_u163 : string) (dtb_u_u164 : string) (dtb_u_u165 : string) (dtb_u_u166 : string) (dtb_u_u173 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u174 : string) (dtb_u_u175 : string) (dtb_u_u176 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u181 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u184 = ((((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect dtb_u_u162) dtb_u_u163) dtb_u_u164) dtb_u_u165) dtb_u_u166) dtb_u_u173) dtb_u_u174) dtb_u_u175) dtb_u_u176) dtb_u_u181) in (let dtb_u_u186 = (match dtb_u_u184 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u188))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u189) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u189)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u189))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u186))))))

# 119 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u184 = ((((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u186 = (match dtb_u_u184 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u188) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u188))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u189) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u189)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u189))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u186)))

# 133 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u190 : string) (dtb_u_u191 : string) (dtb_u_u192 : string) (dtb_u_u193 : string) (dtb_u_u194 : string) (dtb_u_u201 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u202 : string) (dtb_u_u203 : string) (dtb_u_u204 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u205 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u210 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u213 = (((((((((((((Driver_dDt_dCheck.v_dtCheckSourceIncremental_u_udirect dtb_u_u190) dtb_u_u191) dtb_u_u192) dtb_u_u193) dtb_u_u194) dtb_u_u201) dtb_u_u202) dtb_u_u203) dtb_u_u204) B_dData_dList.C_List_Nil) dtb_u_u205) true) dtb_u_u210) in (let dtb_u_u215 = (let dtb_u_u217 = dtb_u_u213 in (match dtb_u_u217 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u218) -> (match dtb_u_u218 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u220; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u221; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u222 } -> (match dtb_u_u221 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u223) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u223).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u224) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u224))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u225) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u222 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u222 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u226) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u226))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u215))))))

# 133 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (nExit : string) (nArgs : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u213 = (((((((((((((Driver_dDt_dCheck.v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) nExit) nArgs) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u215 = (let dtb_u_u217 = dtb_u_u213 in (match dtb_u_u217 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u218) -> (match dtb_u_u218 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u220; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u221; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u222 } -> (match dtb_u_u221 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u223) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u223).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u224) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u224))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u225) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u225; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u222 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u219; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u222 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u226) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u226))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u215)))

# 150 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__43) -> (Base_dDiagnostic.C_Check_ErrC (dtb__43))
  | Base_dDiagnostic.C_Check_OkC (dtb__44) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__45) -> (Base_dDiagnostic.C_Check_ErrC (dtb__45))
  | Base_dDiagnostic.C_Check_OkC (dtb__46) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__46 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 163 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u233 : string) (dtb_u_u234 : string) (dtb_u_u235 : string) (dtb_u_u240 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u241 : string) -> (Obj.repr ((fun (dtb_u_u246 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u249 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u233) dtb_u_u234) dtb_u_u235) dtb_u_u240) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u241))) dtb_u_u246) in (let dtb_u_u251 = (match dtb_u_u249 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u253) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u253))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u254) -> (let dtb_u_u255 = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u254) in (let dtb_u_u256 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u254) in (let dtb_u_u257 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u255)) in (let dtb_u_u258 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u257)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u255)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u258)) (fun (dtb_u_u259 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u260 = { Driver_dDt_dCheck.f_CheckedPackage_checkedProgram = dtb_u_u259; Driver_dDt_dCheck.f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u255); Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u255); Driver_dDt_dCheck.f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u256) (Elab_dTypes.v_dtProgWarnings dtb_u_u259)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u241) dtb_u_u259)) (fun (dtb_u_u261 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u261); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u261); f_PreparedTestEntry_pteParts = dtb_u_u255; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u260 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u251))))))

# 163 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u249 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u251 = (match dtb_u_u249 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u253) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u253))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u254) -> (let dtb_u_u255 = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u254) in (let dtb_u_u256 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u254) in (let dtb_u_u257 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u255)) in (let dtb_u_u258 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u257)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u255)) in ((Base_dCommon.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u258)) (fun (dtb_u_u259 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u260 = { Driver_dDt_dCheck.f_CheckedPackage_checkedProgram = dtb_u_u259; Driver_dDt_dCheck.f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u255); Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u255); Driver_dDt_dCheck.f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u256) (Elab_dTypes.v_dtProgWarnings dtb_u_u259)) } in ((Base_dCommon.v_bind ((v_testEntryOutcome entry) dtb_u_u259)) (fun (dtb_u_u261 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u261); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u261); f_PreparedTestEntry_pteParts = dtb_u_u255; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u260 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u251)))

# 191 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u262 : string) (dtb_u_u263 : string) (dtb_u_u264 : string) (dtb_u_u269 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u270 : string) (dtb_u_u271 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u272 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u271 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u273) -> (let dtb_u_u274 = (Driver_dDt_dMaterialize.v_maybeIfaces dtb_u_u272) in (Obj.repr ((fun (dtb_u_u279 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u282 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u262) dtb_u_u263) dtb_u_u264) dtb_u_u269) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u270))) dtb_u_u273) dtb_u_u274) dtb_u_u279) in (let dtb_u_u284 = (match dtb_u_u282 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u286) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u286))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u287) -> (let dtb_u_u288 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u269) in (let dtb_u_u289 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u288) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u273)) in (let dtb_u_u290 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u288) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u274)) in (let dtb_u_u291 = (((Driver_dDt_dCheck.v_dtIncrementalCheckedCore { Driver_dDt_dCheck.f_DtIncrInput_diCtx = dtb_u_u269; Driver_dDt_dCheck.f_DtIncrInput_diResolved = dtb_u_u287; Driver_dDt_dCheck.f_DtIncrInput_diDepIfaces = dtb_u_u289; Driver_dDt_dCheck.f_DtIncrInput_diCleanIfaces = dtb_u_u290; Driver_dDt_dCheck.f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u291 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u292) -> (match dtb_u_u292 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u293; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u294; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u295 } -> (match dtb_u_u294 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u296) -> ((Base_dCommon.v_bind ((v_testEntryOutcome dtb_u_u270) (dtb_u_u296).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram)) (fun (dtb_u_u297 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u297); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u297); f_PreparedTestEntry_pteParts = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u273) dtb_u_u274); f_PreparedTestEntry_pteChecked = dtb_u_u296 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u298) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u298))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u284))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u262) dtb_u_u263) dtb_u_u264) dtb_u_u269) dtb_u_u270)
  | _ -> failwith "DT: impossible branch"
))

# 191 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u273) -> (let dtb_u_u274 = (Driver_dDt_dMaterialize.v_maybeIfaces mc3) in (let dtb_u_u282 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (mc1))) dtb_u_u273) dtb_u_u274) _u_ueffTok) in (let dtb_u_u284 = (match dtb_u_u282 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u286) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u286))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u287) -> (let dtb_u_u288 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u289 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u288) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u273)) in (let dtb_u_u290 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u288) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u274)) in (let dtb_u_u291 = (((Driver_dDt_dCheck.v_dtIncrementalCheckedCore { Driver_dDt_dCheck.f_DtIncrInput_diCtx = mc0; Driver_dDt_dCheck.f_DtIncrInput_diResolved = dtb_u_u287; Driver_dDt_dCheck.f_DtIncrInput_diDepIfaces = dtb_u_u289; Driver_dDt_dCheck.f_DtIncrInput_diCleanIfaces = dtb_u_u290; Driver_dDt_dCheck.f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u291 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u292) -> (match dtb_u_u292 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u293; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u294; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u295 } -> (match dtb_u_u294 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u296) -> ((Base_dCommon.v_bind ((v_testEntryOutcome mc1) (dtb_u_u296).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram)) (fun (dtb_u_u297 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u297); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u297); f_PreparedTestEntry_pteParts = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u287); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u273) dtb_u_u274); f_PreparedTestEntry_pteChecked = dtb_u_u296 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u298) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u298))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u284)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_dtEvalTestEntryFull_u_udirect nFs) nEnv) nProcess) mc0) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__62; f_PreparedTestEntry_pteOutput = dtb__63; f_PreparedTestEntry_pteParts = dtb__64; f_PreparedTestEntry_pteIfaces = dtb__65; f_PreparedTestEntry_pteChecked = dtb__66 } -> dtb__62
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__67; f_PreparedTestEntry_pteOutput = dtb__68; f_PreparedTestEntry_pteParts = dtb__69; f_PreparedTestEntry_pteIfaces = dtb__70; f_PreparedTestEntry_pteChecked = dtb__71 } -> dtb__68
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__72; f_PreparedTestEntry_pteOutput = dtb__73; f_PreparedTestEntry_pteParts = dtb__74; f_PreparedTestEntry_pteIfaces = dtb__75; f_PreparedTestEntry_pteChecked = dtb__76 } -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 37 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__77; f_PreparedTestEntry_pteOutput = dtb__78; f_PreparedTestEntry_pteParts = dtb__79; f_PreparedTestEntry_pteIfaces = dtb__80; f_PreparedTestEntry_pteChecked = dtb__81 } -> dtb__80
  | _ -> failwith "DT: impossible branch"
))

# 38 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__82; f_PreparedTestEntry_pteOutput = dtb__83; f_PreparedTestEntry_pteParts = dtb__84; f_PreparedTestEntry_pteIfaces = dtb__85; f_PreparedTestEntry_pteChecked = dtb__86 } -> dtb__86
  | _ -> failwith "DT: impossible branch"
))

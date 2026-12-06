open Vuna_runtime
type t_PreparedTestEntry = { f_PreparedTestEntry_pteKind : string; f_PreparedTestEntry_pteOutput : string; f_PreparedTestEntry_pteParts : (Frontend_dAst.t_Decl B_dData_dList.t_List, Loader_dModules.t_Module B_dData_dList.t_List) B_dData_dTuple.t_Tuple2; f_PreparedTestEntry_pteIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List; f_PreparedTestEntry_pteChecked : Driver_dDt_dCheck.t_CheckedPackage }

# 40 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalFile = (fun (dtb_u_u1 : string) (dtb_u_u2 : string) (dtb_u_u3 : string) (dtb_u_u8 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u9 : string) -> (Obj.repr ((fun (dtb_u_u14 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u17 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u1) dtb_u_u2) dtb_u_u3) dtb_u_u8) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u9))) dtb_u_u14) in (let dtb_u_u19 = (match dtb_u_u17 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u21) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u21))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u22) -> (let dtb_u_u23 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u24 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u25 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u24) dtb_u_u23) in ((Base_dCheck.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u25)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u19))))))

# 40 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalFile_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u17 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u19 = (match dtb_u_u17 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u21) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u21))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u22) -> (let dtb_u_u23 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpDecls in (let dtb_u_u24 = (dtb_u_u22).Loader_dLoad.f_ResolvedProject_rpModules in (let dtb_u_u25 = ((Driver_dDt_dSeal.v_sealOpaqueDecls dtb_u_u24) dtb_u_u23) in ((Base_dCheck.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u25)) Driver_dDt_dInterp.v_evalDtMain))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u19)))

# 57 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExpr = (fun (dtb_u_u26 : string) (dtb_u_u27 : string) (dtb_u_u28 : string) (dtb_u_u33 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u34 : string) (dtb_u_u35 : string) -> (Obj.repr ((fun (dtb_u_u40 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u43 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect dtb_u_u26) dtb_u_u27) dtb_u_u28) dtb_u_u33) dtb_u_u34) dtb_u_u35) dtb_u_u40) in (let dtb_u_u45 = (match dtb_u_u43 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u47) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u47))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u48) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u48)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u48))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u45))))))

# 57 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExpr_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u43 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u45 = (match dtb_u_u43 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u47) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u47))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u48) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u48)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u48))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u45)))

# 70 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfo = (fun (dtb_u_u49 : string) (dtb_u_u50 : string) (dtb_u_u51 : string) (dtb_u_u56 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u57 : string) (dtb_u_u58 : string) -> (Obj.repr ((fun (dtb_u_u63 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u66 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect dtb_u_u49) dtb_u_u50) dtb_u_u51) dtb_u_u56) dtb_u_u57) dtb_u_u58) dtb_u_u63) in (let dtb_u_u68 = (match dtb_u_u66 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u70) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u70))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u71)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u68))))))

# 70 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfo_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) _u_ueffTok -> (let dtb_u_u66 = (((((((Driver_dDt_dRepl.v_replProgramFull_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) _u_ueffTok) in (let dtb_u_u68 = (match dtb_u_u66 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u70) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u70))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u71) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u71)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u71))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u68)))

# 81 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithAuxCache = (fun (dtb_u_u72 : string) (dtb_u_u73 : string) (dtb_u_u74 : string) (dtb_u_u79 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u80 : string) (dtb_u_u81 : string) (dtb_u_u82 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u83 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u88 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u91 = (((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect dtb_u_u72) dtb_u_u73) dtb_u_u74) dtb_u_u79) dtb_u_u80) dtb_u_u81) dtb_u_u82) dtb_u_u83) dtb_u_u88) in (let dtb_u_u93 = (match dtb_u_u91 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u95) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u95))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u96) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u96))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u96))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u97) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u97))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u98) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u98; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u96) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u93))))))

# 81 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u91 = (((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u93 = (match dtb_u_u91 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u95) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u95))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u96) -> (match ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u96))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u96))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u97) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u97))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u98) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u98; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u96) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u93)))

# 94 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithAuxCache = (fun (dtb_u_u99 : string) (dtb_u_u100 : string) (dtb_u_u101 : string) (dtb_u_u106 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u107 : string) (dtb_u_u108 : string) (dtb_u_u109 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u110 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u115 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u118 = (((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect dtb_u_u99) dtb_u_u100) dtb_u_u101) dtb_u_u106) dtb_u_u107) dtb_u_u108) dtb_u_u109) dtb_u_u110) dtb_u_u115) in (let dtb_u_u120 = (match dtb_u_u118 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u122) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u122))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u123) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u123))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u123))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u124) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u124))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u125) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u125; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u123) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u120))))))

# 94 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithAuxCache_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u118 = (((((((((Driver_dDt_dRepl.v_replProgramWithIfacesAux_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) ifaces) cache) _u_ueffTok) in (let dtb_u_u120 = (match dtb_u_u118 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u122) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u122))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u123) -> (match ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u123))) (B_dData_dTuple_dOps.v_secondOf (B_dData_dTuple_dOps.v_firstOf dtb_u_u123))) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u124) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u124))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u125) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb_u_u125; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb_u_u123) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u120)))

# 107 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithIfaces = (fun (dtb_u_u126 : string) (dtb_u_u127 : string) (dtb_u_u128 : string) (dtb_u_u133 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u134 : string) (dtb_u_u135 : string) (dtb_u_u136 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u141 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u144 = ((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect dtb_u_u126) dtb_u_u127) dtb_u_u128) dtb_u_u133) dtb_u_u134) dtb_u_u135) dtb_u_u136) dtb_u_u141) in (let dtb_u_u146 = (match dtb_u_u144 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u148) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u148))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u149) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u149)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u149))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u146))))))

# 107 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprInfoWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u144 = ((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u146 = (match dtb_u_u144 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u148) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u148))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u149) -> ((Elab_dDriver.v_dtEvalExprInInfo (B_dData_dTuple_dOps.v_firstOf dtb_u_u149)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u149))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u146)))

# 117 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithIfaces = (fun (dtb_u_u150 : string) (dtb_u_u151 : string) (dtb_u_u152 : string) (dtb_u_u157 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u158 : string) (dtb_u_u159 : string) (dtb_u_u160 : Driver_dIface.t_ModuleState B_dData_dList.t_List) -> (Obj.repr ((fun (dtb_u_u165 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u168 = ((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect dtb_u_u150) dtb_u_u151) dtb_u_u152) dtb_u_u157) dtb_u_u158) dtb_u_u159) dtb_u_u160) dtb_u_u165) in (let dtb_u_u170 = (match dtb_u_u168 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u172) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u172))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u173) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u173)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u173))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u170))))))

# 117 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalExprWithIfaces_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (program : string) (exprSource : string) (ifaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) _u_ueffTok -> (let dtb_u_u168 = ((((((((Driver_dDt_dRepl.v_replProgramWithIfaces_u_udirect nFs) nEnv) nProcess) ctx) program) exprSource) ifaces) _u_ueffTok) in (let dtb_u_u170 = (match dtb_u_u168 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u172) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u172))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u173) -> ((Elab_dDriver.v_dtEvalExprIn (B_dData_dTuple_dOps.v_firstOf dtb_u_u173)) (B_dData_dTuple_dOps.v_secondOf dtb_u_u173))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u170)))

# 131 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalSourceIncremental = (fun (dtb_u_u174 : string) (dtb_u_u175 : string) (dtb_u_u176 : string) (dtb_u_u181 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u182 : string) (dtb_u_u183 : string) (dtb_u_u184 : Driver_dIface.t_ModuleState B_dData_dList.t_List) (dtb_u_u185 : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) -> (Obj.repr ((fun (dtb_u_u190 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u193 = (((((((((((Driver_dDt_dCheck.v_dtCheckSourceIncremental_u_udirect dtb_u_u174) dtb_u_u175) dtb_u_u176) dtb_u_u181) dtb_u_u182) dtb_u_u183) dtb_u_u184) B_dData_dList.C_List_Nil) dtb_u_u185) true) dtb_u_u190) in (let dtb_u_u195 = (let dtb_u_u197 = dtb_u_u193 in (match dtb_u_u197 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u198) -> (match dtb_u_u198 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u200; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u201; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u202 } -> (match dtb_u_u201 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u203) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u203).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u204) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u204))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u205) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u205; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u202 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u202 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u206) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u206))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u195))))))

# 131 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalSourceIncremental_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (label : string) (source : string) (depIfaces : Driver_dIface.t_ModuleState B_dData_dList.t_List) (cache : Driver_dDt_dSessionCache.t_AuxCache B_dData_dMaybe.t_Maybe) _u_ueffTok -> (let dtb_u_u193 = (((((((((((Driver_dDt_dCheck.v_dtCheckSourceIncremental_u_udirect nFs) nEnv) nProcess) ctx) label) source) depIfaces) B_dData_dList.C_List_Nil) cache) true) _u_ueffTok) in (let dtb_u_u195 = (let dtb_u_u197 = dtb_u_u193 in (match dtb_u_u197 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u198) -> (match dtb_u_u198 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple4_t4_u1 = dtb_u_u200; B_dData_dTuple.f_Tuple4_t4_u2 = dtb_u_u201; B_dData_dTuple.f_Tuple4_t4_u3 = dtb_u_u202 } -> (match dtb_u_u201 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u203) -> (match (Driver_dDt_dInterp.v_evalDtMain (dtb_u_u203).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram) with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u204) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u204))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u205) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u205; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u202 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u199; B_dData_dTuple.f_Tuple3_t3_u1 = ""; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u202 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u206) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u206))
  | _ -> failwith "DT: impossible branch"
)) in dtb_u_u195)))

# 148 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_testEntryOutcome = (fun (entry : string) (prog : Elab_dTypes.t_DtProgram) -> (match ((Driver_dDt_dInterp.v_mainInfoOfDefs entry) (Elab_dTypes.v_dtProgDefs prog)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__43) -> (Base_dDiagnostic.C_Check_ErrC (dtb__43))
  | Base_dDiagnostic.C_Check_OkC (dtb__44) -> (if (Driver_dDt_dInterp.v_isPureTestKind (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind) then (match (Driver_dDt_dInterp.v_evalDtMain prog) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__45) -> (Base_dDiagnostic.C_Check_ErrC (dtb__45))
  | Base_dDiagnostic.C_Check_OkC (dtb__46) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__46 }))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__44).Driver_dDt_dInterp.f_MainInfo_miKind; B_dData_dTuple.f_Tuple2_t2_u1 = "" })))
  | _ -> failwith "DT: impossible branch"
))

# 161 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntryFull = (fun (dtb_u_u213 : string) (dtb_u_u214 : string) (dtb_u_u215 : string) (dtb_u_u220 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u221 : string) -> (Obj.repr ((fun (dtb_u_u226 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u229 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect dtb_u_u213) dtb_u_u214) dtb_u_u215) dtb_u_u220) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u221))) dtb_u_u226) in (let dtb_u_u231 = (match dtb_u_u229 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u233) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u233))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u234) -> (let dtb_u_u235 = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u234) in (let dtb_u_u236 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u234) in (let dtb_u_u237 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u235)) in (let dtb_u_u238 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u237)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u235)) in ((Base_dCheck.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u238)) (fun (dtb_u_u239 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u240 = { Driver_dDt_dCheck.f_CheckedPackage_checkedProgram = dtb_u_u239; Driver_dDt_dCheck.f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u235); Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u235); Driver_dDt_dCheck.f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u236) (Elab_dTypes.v_dtProgWarnings dtb_u_u239)) } in ((Base_dCheck.v_bind ((v_testEntryOutcome dtb_u_u221) dtb_u_u239)) (fun (dtb_u_u241 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u241); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u241); f_PreparedTestEntry_pteParts = dtb_u_u235; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u240 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u231))))))

# 161 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntryFull_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (ctx : Frontend_dPackages_dPkg.t_PackageContext) (entry : string) _u_ueffTok -> (let dtb_u_u229 = ((((((Driver_dDt_dLoad.v_dtLoadParts_u_udirect nFs) nEnv) nProcess) ctx) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (entry))) _u_ueffTok) in (let dtb_u_u231 = (match dtb_u_u229 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u233) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u233))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u234) -> (let dtb_u_u235 = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u234) in (let dtb_u_u236 = (Driver_dDt_dUtil.v_resolvedWarns dtb_u_u234) in (let dtb_u_u237 = (Loader_dModules.v_moduleTopoOrder (B_dData_dTuple_dOps.v_secondOf dtb_u_u235)) in (let dtb_u_u238 = ((B_dData_dList.v_append ((B_dData_dList.v_concatMap Loader_dModules.v_moduleDeclsOf) dtb_u_u237)) (B_dData_dTuple_dOps.v_firstOf dtb_u_u235)) in ((Base_dCheck.v_bind (Elab_dDriver.v_elabProgramFull dtb_u_u238)) (fun (dtb_u_u239 : Elab_dTypes.t_DtProgram) -> (let dtb_u_u240 = { Driver_dDt_dCheck.f_CheckedPackage_checkedProgram = dtb_u_u239; Driver_dDt_dCheck.f_CheckedPackage_checkedModules = (B_dData_dTuple_dOps.v_secondOf dtb_u_u235); Driver_dDt_dCheck.f_CheckedPackage_checkedEntryDecls = (B_dData_dTuple_dOps.v_firstOf dtb_u_u235); Driver_dDt_dCheck.f_CheckedPackage_checkedInherited = B_dData_dList.C_List_Nil; Driver_dDt_dCheck.f_CheckedPackage_checkedWarnings = ((B_dData_dList.v_append dtb_u_u236) (Elab_dTypes.v_dtProgWarnings dtb_u_u239)) } in ((Base_dCheck.v_bind ((v_testEntryOutcome entry) dtb_u_u239)) (fun (dtb_u_u241 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u241); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u241); f_PreparedTestEntry_pteParts = dtb_u_u235; f_PreparedTestEntry_pteIfaces = B_dData_dList.C_List_Nil; f_PreparedTestEntry_pteChecked = dtb_u_u240 })))))))))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u231)))

# 189 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntry = (fun (dtb_u_u242 : string) (dtb_u_u243 : string) (dtb_u_u244 : string) (dtb_u_u249 : Frontend_dPackages_dPkg.t_PackageContext) (dtb_u_u250 : string) (dtb_u_u251 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (dtb_u_u252 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) -> (match dtb_u_u251 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u253) -> (let dtb_u_u254 = (Driver_dDt_dMaterialize.v_maybeIfaces dtb_u_u252) in (Obj.repr ((fun (dtb_u_u259 : B_dEffect_dCore.t_EffUnit) -> (let dtb_u_u262 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect dtb_u_u242) dtb_u_u243) dtb_u_u244) dtb_u_u249) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (dtb_u_u250))) dtb_u_u253) dtb_u_u254) dtb_u_u259) in (let dtb_u_u264 = (match dtb_u_u262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u266) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u266))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dPkg.v_contextPackageName dtb_u_u249) in (let dtb_u_u269 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u268) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u253)) in (let dtb_u_u270 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u268) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u254)) in (let dtb_u_u271 = (((Driver_dDt_dCheck.v_dtIncrementalCheckedCore { Driver_dDt_dCheck.f_DtIncrInput_diCtx = dtb_u_u249; Driver_dDt_dCheck.f_DtIncrInput_diResolved = dtb_u_u267; Driver_dDt_dCheck.f_DtIncrInput_diDepIfaces = dtb_u_u269; Driver_dDt_dCheck.f_DtIncrInput_diCleanIfaces = dtb_u_u270; Driver_dDt_dCheck.f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u271 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u272) -> (match dtb_u_u272 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u273; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u274; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u275 } -> (match dtb_u_u274 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u276) -> ((Base_dCheck.v_bind ((v_testEntryOutcome dtb_u_u250) (dtb_u_u276).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram)) (fun (dtb_u_u277 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u277); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u277); f_PreparedTestEntry_pteParts = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u253) dtb_u_u254); f_PreparedTestEntry_pteChecked = dtb_u_u276 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u278) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u278))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u264))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_dtEvalTestEntryFull dtb_u_u242) dtb_u_u243) dtb_u_u244) dtb_u_u249) dtb_u_u250)
  | _ -> failwith "DT: impossible branch"
))

# 189 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_dtEvalTestEntry_u_udirect = (fun (nFs : string) (nEnv : string) (nProcess : string) (mc0 : Frontend_dPackages_dPkg.t_PackageContext) (mc1 : string) (mc2 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) (mc3 : Driver_dIface.t_ModuleState B_dData_dList.t_List B_dData_dMaybe.t_Maybe) _u_ueffTok -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u253) -> (let dtb_u_u254 = (Driver_dDt_dMaterialize.v_maybeIfaces mc3) in (let dtb_u_u262 = ((((((((Driver_dDt_dLoad.v_dtLoadTargetPartsIncremental_u_udirect nFs) nEnv) nProcess) mc0) (Driver_dDt_dLoad.C_CheckTarget_TargetEntry (mc1))) dtb_u_u253) dtb_u_u254) _u_ueffTok) in (let dtb_u_u264 = (match dtb_u_u262 with
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u266) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u266))
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u267) -> (let dtb_u_u268 = (Frontend_dPackages_dPkg.v_contextPackageName mc0) in (let dtb_u_u269 = (((Driver_dDt_dMaterialize.v_materializedDeps dtb_u_u268) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u253)) in (let dtb_u_u270 = (((Driver_dDt_dMaterialize.v_materializedOwn dtb_u_u268) (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267)) (Driver_dIface.v_restoreDefLocsSpans dtb_u_u254)) in (let dtb_u_u271 = (((Driver_dDt_dCheck.v_dtIncrementalCheckedCore { Driver_dDt_dCheck.f_DtIncrInput_diCtx = mc0; Driver_dDt_dCheck.f_DtIncrInput_diResolved = dtb_u_u267; Driver_dDt_dCheck.f_DtIncrInput_diDepIfaces = dtb_u_u269; Driver_dDt_dCheck.f_DtIncrInput_diCleanIfaces = dtb_u_u270; Driver_dDt_dCheck.f_DtIncrInput_diCache = B_dData_dMaybe.C_Maybe_Nothing }) true) B_dData_dMaybe.C_Maybe_Nothing) in (match dtb_u_u271 with
  | Base_dDiagnostic.C_Check_OkC (dtb_u_u272) -> (match dtb_u_u272 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb_u_u273; B_dData_dTuple.f_Tuple3_t3_u1 = dtb_u_u274; B_dData_dTuple.f_Tuple3_t3_u2 = dtb_u_u275 } -> (match dtb_u_u274 with
  | B_dData_dMaybe.C_Maybe_Just (dtb_u_u276) -> ((Base_dCheck.v_bind ((v_testEntryOutcome mc1) (dtb_u_u276).Driver_dDt_dCheck.f_CheckedPackage_checkedProgram)) (fun (dtb_u_u277 : (string, string) B_dData_dTuple.t_Tuple2) -> (Base_dDiagnostic.C_Check_OkC ({ f_PreparedTestEntry_pteKind = (B_dData_dTuple_dOps.v_firstOf dtb_u_u277); f_PreparedTestEntry_pteOutput = (B_dData_dTuple_dOps.v_secondOf dtb_u_u277); f_PreparedTestEntry_pteParts = (Driver_dDt_dUtil.v_resolvedParts dtb_u_u267); f_PreparedTestEntry_pteIfaces = ((B_dData_dList.v_append dtb_u_u253) dtb_u_u254); f_PreparedTestEntry_pteChecked = dtb_u_u276 }))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.v_icInternal "test-entry-package")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiagnostic.C_Check_ErrC (dtb_u_u278) -> (Base_dDiagnostic.C_Check_ErrC (dtb_u_u278))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
) in dtb_u_u264)))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_dtEvalTestEntryFull_u_udirect nFs) nEnv) nProcess) mc0) mc1) _u_ueffTok)
  | _ -> failwith "DT: impossible branch"
))

# 32 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteKind = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__62; f_PreparedTestEntry_pteOutput = dtb__63; f_PreparedTestEntry_pteParts = dtb__64; f_PreparedTestEntry_pteIfaces = dtb__65; f_PreparedTestEntry_pteChecked = dtb__66 } -> dtb__62
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteOutput = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__67; f_PreparedTestEntry_pteOutput = dtb__68; f_PreparedTestEntry_pteParts = dtb__69; f_PreparedTestEntry_pteIfaces = dtb__70; f_PreparedTestEntry_pteChecked = dtb__71 } -> dtb__68
  | _ -> failwith "DT: impossible branch"
))

# 34 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteParts = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__72; f_PreparedTestEntry_pteOutput = dtb__73; f_PreparedTestEntry_pteParts = dtb__74; f_PreparedTestEntry_pteIfaces = dtb__75; f_PreparedTestEntry_pteChecked = dtb__76 } -> dtb__74
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteIfaces = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__77; f_PreparedTestEntry_pteOutput = dtb__78; f_PreparedTestEntry_pteParts = dtb__79; f_PreparedTestEntry_pteIfaces = dtb__80; f_PreparedTestEntry_pteChecked = dtb__81 } -> dtb__80
  | _ -> failwith "DT: impossible branch"
))

# 36 "Vuna/Compiler/Driver/Dt/Eval.vuna"
let v_pteChecked = (fun (p : t_PreparedTestEntry) -> (match p with
  | { f_PreparedTestEntry_pteKind = dtb__82; f_PreparedTestEntry_pteOutput = dtb__83; f_PreparedTestEntry_pteParts = dtb__84; f_PreparedTestEntry_pteIfaces = dtb__85; f_PreparedTestEntry_pteChecked = dtb__86 } -> dtb__86
  | _ -> failwith "DT: impossible branch"
))

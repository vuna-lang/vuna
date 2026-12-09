open Vuna_runtime
type t_BranchVerdict = C_BranchVerdict_BranchOk | C_BranchVerdict_BranchImpossibleIndex | C_BranchVerdict_BranchImpossibleEmptyCtx

# 46 "Vunac/Elab/Case.vuna"
let v_unifyErr = (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_ImpossibleBranchIndex) [||])))

# 67 "Vunac/Elab/Case.vuna"
let v_idxFuelBase = 4096

# 129 "Vunac/Elab/Case.vuna"
let v_occursFreshLevel = (fun (depth : int) (lvl : int) -> (if (depth = lvl) then (lvl + 1) else depth))

# 101 "Vunac/Elab/Case.vuna"
let rec v_occursLevel = (fun (fuel : int) (depth : int) (lvl : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match v with
  | Core_dTerm.C_Value_VNeutral (dtb__0) -> (match dtb__0 with
  | Core_dTerm.C_Neutral_NVar (dtb__1, dtb__2, dtb__3) -> (if (dtb__2 = lvl) then true else ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__3))
  | Core_dTerm.C_Neutral_NGlobal (dtb__4, dtb__5) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__5)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__6, dtb__7, dtb__8, dtb__9, dtb__10) -> (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__9) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) ((Core_dEval.v_applyClosure dtb__10) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_occurs", ((v_occursFreshLevel depth) lvl), Core.C_List_Nil)))))))
  | Core_dTerm.C_Value_VLam (dtb__11, dtb__12, dtb__13) -> ((((v_occursLevel (fuel - 1)) depth) lvl) ((Core_dEval.v_applyClosure dtb__13) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_occurs", ((v_occursFreshLevel depth) lvl), Core.C_List_Nil))))))
  | Core_dTerm.C_Value_VMeta (dtb__14, dtb__15) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__15)
  | Core_dTerm.C_Value_VCon (dtb__16, dtb__17) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__17)
  | Core_dTerm.C_Value_VApp (dtb__18, dtb__19) -> (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__18) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__19))
  | Core_dTerm.C_Value_VCase (dtb__20, dtb__21) -> ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__20)
  | Core_dTerm.C_Value_VProj (dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__22)
  | Core_dTerm.C_Value_VIf (dtb__27, dtb__28, dtb__29) -> (if (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__27) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) (Core_dEval.v_evalClosure dtb__28))) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) (Core_dEval.v_evalClosure dtb__29)))
  | Core_dTerm.C_Value_VType (dtb__30) -> false
  | Core_dTerm.C_Value_VInt (dtb__31) -> false
  | Core_dTerm.C_Value_VNat (dtb__32) -> false
  | Core_dTerm.C_Value_VStr (dtb__33) -> false
  | Core_dTerm.C_Value_VFloat (dtb__34) -> false
  | Core_dTerm.C_Value_VBool (dtb__35) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 132 "Vunac/Elab/Case.vuna"
and v_occursLevelList = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__36, dtb__37) -> (if ((((v_occursLevel (mc0 - 1)) mc1) mc2) dtb__36) then true else ((((v_occursLevelList (mc0 - 1)) mc1) mc2) dtb__37))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 139 "Vunac/Elab/Case.vuna"
let v_occursFuel = 1000000

# 244 "Vunac/Elab/Case.vuna"
let v_unifyIdxConv = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) a) b) with
  | Base_dDiagnostic.C_Check_OkC (dtb__38) -> (Base_dDiagnostic.C_Check_OkC (acc))
  | Base_dDiagnostic.C_Check_ErrC (dtb__39) -> v_unifyErr
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vunac/Elab/Case.vuna"
let rec v_unifyIdxList = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (fuel : int) (xs : Core_dTerm.t_Value Core.t_List) (ys : Core_dTerm.t_Value Core.t_List) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_IndexFuel) [||]))) else ((((((v_unifyIdxListGo ec) acc) depth) fuel) xs) ys)))
# 54 "Vunac/Elab/Case.vuna"
and v_unifyIdxListGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : int) (mc3 : int) (mc4 : Core_dTerm.t_Value Core.t_List) (mc5 : Core_dTerm.t_Value Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__40, dtb__41) -> (match mc5 with
  | Core.C_List__x58__x58_ (dtb__42, dtb__43) -> ((Base_dCheck.v_bind ((((((v_unifyIdx mc0) mc1) mc2) (mc3 - 1)) dtb__40) dtb__42)) (fun (acc2 : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((((((v_unifyIdxList mc0) acc2) mc2) (mc3 - 1)) dtb__41) dtb__43)))
  | _ -> v_unifyErr
)
  | Core.C_List_Nil -> (match mc5 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (mc1))
  | _ -> v_unifyErr
)
  | _ -> failwith "DT: impossible branch"
))
# 74 "Vunac/Elab/Case.vuna"
and v_unifyIdx = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg Base_dErrorCatalog_dElab.C_TcError_IndexFuel) [||]))) else (let a2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue acc) Core_dTerm.v_defaultFuel) a)) in (let b2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue acc) Core_dTerm.v_defaultFuel) b)) in (let nd_uscrut8 = a2 in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__44) -> (match dtb__44 with
  | Core_dTerm.C_Neutral_NVar (dtb__45, dtb__46, dtb__47) -> (match dtb__47 with
  | Core.C_List_Nil -> (let nd_uscrut14 = b2 in (match nd_uscrut14 with
  | Core_dTerm.C_Value_VNeutral (dtb__48) -> (match dtb__48 with
  | Core_dTerm.C_Neutral_NVar (dtb__49, dtb__50, dtb__51) -> (match dtb__51 with
  | Core.C_List_Nil -> (if (dtb__46 = dtb__50) then (Base_dDiagnostic.C_Check_OkC (acc)) else (if (dtb__46 < dtb__50) then (if ((((v_occursLevel v_occursFuel) depth) dtb__50) a2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__50; B_dData_dTuple.f_Tuple2_t2_u1 = a2 }, acc))))) else (if ((((v_occursLevel v_occursFuel) depth) dtb__46) b2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = b2 }, acc)))))))
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__46) b2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = b2 }, acc)))))
)
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__46) b2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = b2 }, acc)))))
)
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__46) b2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__46; B_dData_dTuple.f_Tuple2_t2_u1 = b2 }, acc)))))
))
  | _ -> (let nd_uscrut13 = b2 in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__52) -> (match dtb__52 with
  | Core_dTerm.C_Neutral_NVar (dtb__53, dtb__54, dtb__55) -> (match dtb__55 with
  | Core.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__54) a2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__54; B_dData_dTuple.f_Tuple2_t2_u1 = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
)
  | _ -> (let nd_uscrut10 = b2 in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__56) -> (match dtb__56 with
  | Core_dTerm.C_Neutral_NVar (dtb__57, dtb__58, dtb__59) -> (match dtb__59 with
  | Core.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__58) a2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__58; B_dData_dTuple.f_Tuple2_t2_u1 = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
)
  | _ -> (let nd_uscrut9 = b2 in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__60) -> (match dtb__60 with
  | Core_dTerm.C_Neutral_NVar (dtb__61, dtb__62, dtb__63) -> (match dtb__63 with
  | Core.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__62) a2) then v_unifyErr else (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__62; B_dData_dTuple.f_Tuple2_t2_u1 = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
))))))
# 144 "Vunac/Elab/Case.vuna"
and v_unifyNatLiteral = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (fuel : int) (n : int) (other : Core_dTerm.t_Value) -> (match other with
  | Core_dTerm.C_Value_VNat (dtb__64) -> (if (n = dtb__64) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | Core_dTerm.C_Value_VCon (dtb__65, dtb__66) -> ((((((v_unifyNatView ec) acc) depth) fuel) n) other)
  | Core_dTerm.C_Value_VNeutral (dtb__67) -> ((((((v_unifyNatView ec) acc) depth) fuel) n) other)
  | Core_dTerm.C_Value_VApp (dtb__68, dtb__69) -> ((((((v_unifyNatView ec) acc) depth) fuel) n) other)
  | Core_dTerm.C_Value_VType (dtb__70) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VPi (dtb__71, dtb__72, dtb__73, dtb__74, dtb__75) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VLam (dtb__76, dtb__77, dtb__78) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VMeta (dtb__79, dtb__80) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VCase (dtb__81, dtb__82) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VProj (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VInt (dtb__88) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VStr (dtb__89) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VBool (dtb__90) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VIf (dtb__91, dtb__92, dtb__93) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | Core_dTerm.C_Value_VFloat (dtb__94) -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | _ -> failwith "DT: impossible branch"
))
# 164 "Vunac/Elab/Case.vuna"
and v_unifyNatView = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (fuel : int) (n : int) (other : Core_dTerm.t_Value) -> (match (Core_dNatView.v_natView other) with
  | Core_dNatView.C_NatView_NatZero -> (if (n = 0) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | Core_dNatView.C_NatView_NatSucc (dtb__95) -> (if (n <= 0) then v_unifyErr else ((((((v_unifyIdx ec) acc) depth) (fuel - 1)) (Core_dTerm.C_Value_VNat ((n - 1)))) dtb__95))
  | Core_dNatView.C_NatView_NatStuck -> (((((v_unifyIdxConv ec) acc) depth) (Core_dTerm.C_Value_VNat (n))) other)
  | _ -> failwith "DT: impossible branch"
))
# 172 "Vunac/Elab/Case.vuna"
and v_unifyIdxRigid = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then v_unifyErr else (let nd_uscrut6 = a in (match nd_uscrut6 with
  | Core_dTerm.C_Value_VIf (dtb__96, dtb__97, dtb__98) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__99, dtb__100, dtb__101, dtb__102, dtb__103) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__104, dtb__105) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__106, dtb__107) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__108, dtb__109) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VNeutral (dtb__110) -> (match dtb__110 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__111, dtb__112) -> (let nd_uscrut10 = b in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VFloat (dtb__113) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VIf (dtb__114, dtb__115, dtb__116) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__117) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VStr (dtb__118) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VInt (dtb__119) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__120, dtb__121, dtb__122, dtb__123, dtb__124) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__125, dtb__126) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__127, dtb__128) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__129, dtb__130) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VLam (dtb__131, dtb__132, dtb__133) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__134, dtb__135, dtb__136, dtb__137, dtb__138) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VType (dtb__139) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VCon (dtb__140, dtb__141) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VNat (dtb__142) -> ((((((v_unifyNatLiteral ec) acc) depth) (fuel - 1)) dtb__142) a)
  | Core_dTerm.C_Value_VNeutral (dtb__143) -> (match dtb__143 with
  | Core_dTerm.C_Neutral_NVar (dtb__144, dtb__145, dtb__146) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Neutral_NGlobal (dtb__147, dtb__148) -> (if (dtb__111 = dtb__147) then ((((((v_unifyIdxList ec) acc) depth) (fuel - 1)) dtb__112) dtb__148) else (((((v_unifyIdxConv ec) acc) depth) a) b))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (((((v_unifyIdxConv ec) acc) depth) a) b)
)
  | Core_dTerm.C_Value_VLam (dtb__149, dtb__150, dtb__151) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__152, dtb__153, dtb__154, dtb__155, dtb__156) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__157) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__158) -> (if (((Core.v__x61__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) dtb__157) dtb__158) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VFloat (dtb__159) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__160) -> (if (dtb__159 = dtb__160) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VStr (dtb__161) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__162) -> (if (dtb__161 = dtb__162) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VNat (dtb__163) -> ((((((v_unifyNatLiteral ec) acc) depth) (fuel - 1)) dtb__163) b)
  | Core_dTerm.C_Value_VInt (dtb__164) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__165) -> (if (dtb__164 = dtb__165) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VType (dtb__166) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__167) -> (if ((Core_dTerm.v_levelEq dtb__166) dtb__167) then (Base_dDiagnostic.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VCon (dtb__168, dtb__169) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__170, dtb__171) -> (if (dtb__168 = dtb__170) then ((((((v_unifyIdxList ec) acc) depth) (fuel - 1)) dtb__169) dtb__171) else v_unifyErr)
  | Core_dTerm.C_Value_VNat (dtb__172) -> ((((((v_unifyNatLiteral ec) acc) depth) (fuel - 1)) dtb__172) a)
  | Core_dTerm.C_Value_VType (dtb__173) -> v_unifyErr
  | Core_dTerm.C_Value_VPi (dtb__174, dtb__175, dtb__176, dtb__177, dtb__178) -> v_unifyErr
  | Core_dTerm.C_Value_VLam (dtb__179, dtb__180, dtb__181) -> v_unifyErr
  | Core_dTerm.C_Value_VNeutral (dtb__182) -> v_unifyErr
  | Core_dTerm.C_Value_VMeta (dtb__183, dtb__184) -> v_unifyErr
  | Core_dTerm.C_Value_VApp (dtb__185, dtb__186) -> v_unifyErr
  | Core_dTerm.C_Value_VCase (dtb__187, dtb__188) -> v_unifyErr
  | Core_dTerm.C_Value_VProj (dtb__189, dtb__190, dtb__191, dtb__192, dtb__193) -> v_unifyErr
  | Core_dTerm.C_Value_VInt (dtb__194) -> v_unifyErr
  | Core_dTerm.C_Value_VStr (dtb__195) -> v_unifyErr
  | Core_dTerm.C_Value_VBool (dtb__196) -> v_unifyErr
  | Core_dTerm.C_Value_VIf (dtb__197, dtb__198, dtb__199) -> v_unifyErr
  | Core_dTerm.C_Value_VFloat (dtb__200) -> v_unifyErr
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 70 "Vunac/Elab/Case.vuna"
let v_unifyIdxListDefault = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (depth : int) (xs : Core_dTerm.t_Value Core.t_List) (ys : Core_dTerm.t_Value Core.t_List) -> ((((((v_unifyIdxList ec) acc) depth) v_idxFuelBase) xs) ys))

# 264 "Vunac/Elab/Case.vuna"
let v_branchIsReachable = (fun (mc0 : t_BranchVerdict) -> (match mc0 with
  | C_BranchVerdict_BranchOk -> true
  | _ -> false
))

# 306 "Vunac/Elab/Case.vuna"
let rec v_firstColumnEnv = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) -> (let dtnat__201 = mc0 in (if (dtnat__201 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let dtb__202 = (dtnat__201 - 1) in (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__203, dtb__204, dtb__205, dtb__206, dtb__207) -> (if dtb__204 then (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__203) dtb__206) mc2) in (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__203, (Elab_dTypes.v_ctxDepth mc2), Core.C_List_Nil)))) in ((((v_firstColumnEnv dtb__202) mc1) ctx2) ((Core_dEval.v_applyClosure dtb__207) v)))) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc2; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__206 })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))

# 324 "Vunac/Elab/Case.vuna"
let v_firstColumnIsNat = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) -> (let nd_uscrut3 = ((((v_firstColumnEnv (bi_natFromInt 512)) ec) ctx) ty) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> (match dtb__208 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 } -> (let nd_uscrut10 = ((Elab_dTypes.v_forceVal ec) dtb__210) in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__211) -> (match dtb__211 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__212, dtb__213) -> (match dtb__213 with
  | Core.C_List_Nil -> (dtb__212 = Base_dIntrinsics.v_natTypeName)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)))

# 379 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_wildArgs = (fun (n : int) -> (if (n <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild (Frontend_dAst.v_noNodeRef)), (v_wildArgs (n - 1))))))

# 383 "Vunac/Elab/Case.vuna"
let rec v_ctorExplicitArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__214, dtb__215, dtb__216, dtb__217, dtb__218) -> (if dtb__215 then (v_ctorExplicitArity dtb__218) else (1 + (v_ctorExplicitArity dtb__218)))
  | _ -> 0
))

# 418 "Vunac/Elab/Case.vuna"
let rec v_rigidIdxVals = (fun (mc0 : Core_dTerm.t_Value Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__219, dtb__220) -> (if (v_isRigidVal dtb__219) then (v_rigidIdxVals dtb__220) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 422 "Vunac/Elab/Case.vuna"
and v_isRigidVal = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__221) -> true
  | Core_dTerm.C_Value_VFloat (dtb__222) -> true
  | Core_dTerm.C_Value_VStr (dtb__223) -> true
  | Core_dTerm.C_Value_VNat (dtb__224) -> true
  | Core_dTerm.C_Value_VInt (dtb__225) -> true
  | Core_dTerm.C_Value_VType (dtb__226) -> true
  | Core_dTerm.C_Value_VCon (dtb__227, dtb__228) -> (v_rigidIdxVals dtb__228)
  | _ -> false
))

# 451 "Vunac/Elab/Case.vuna"
let rec v_bindCtorGo = (fun (cname : string) (fields : string Core.t_List) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Term) (subpats : Frontend_dAst.t_Pat Core.t_List) (acc : Core_dTerm.t_Binder Core.t_List) -> (match ty with
  | Core_dTerm.C_Term_TPi (dtb__229, dtb__230, dtb__231, dtb__232, dtb__233) -> (let domVal = ((Core_dEval.v_eval ((Elab_dTypes.v_ctxEnv Elab_dTypes.C_CtxEnvView_CtxEnvDeclared) ctx)) dtb__232) in (if dtb__230 then (let famName = (dtb__229 ^ "#fam") in (let ctx2 = (((Elab_dTypes.v_ctxBindValue famName) domVal) ctx) in ((((((v_bindCtorGo cname) fields) ctx2) dtb__233) subpats) (Core.C_List__x58__x58_ ((Core_dTerm.v_binderOfPair { B_dData_dTuple.f_Tuple2_t2_u0 = famName; B_dData_dTuple.f_Tuple2_t2_u1 = Core_dTerm.C_Rig_Rig0 }), acc))))) else (match subpats with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_ErrC (((Base_dErrorCatalog_dElab.v_tcMsg (Base_dErrorCatalog_dElab.C_TcError_CaseBranchTooFewArgs ("", ""))) (((dtp_arrayInsertAt (((dtp_arrayInsertAt [||]) 0) ((B_dData_dString.v_join ", ") fields))) 0) cname))))
  | Core.C_List__x58__x58_ (dtb__234, dtb__235) -> (match dtb__234 with
  | Frontend_dAst.C_Pat_PVar (dtb__236, dtb__237) -> ((((((((((v_bindCtorField cname) ((B_dData_dList.v_drop 1) fields)) ctx) dtb__231) domVal) dtb__233) dtb__236) ((Base_dLoc.v_spanAtName dtb__236) (Frontend_dAst.v_nodeRefSpan dtb__237))) dtb__235) acc)
  | Frontend_dAst.C_Pat_PWild (dtb__238) -> ((((((((((v_bindCtorField cname) ((B_dData_dList.v_drop 1) fields)) ctx) dtb__231) domVal) dtb__233) "_") (Frontend_dAst.v_nodeRefSpan dtb__238)) dtb__235) acc)
  | Frontend_dAst.C_Pat_PAs (dtb__239, dtb__240, dtb__241) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__234)) Base_dErrorCatalog_dElab.C_TcError_NestedPatterns)
  | Frontend_dAst.C_Pat_PCon (dtb__242, dtb__243, dtb__244) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__234)) Base_dErrorCatalog_dElab.C_TcError_NestedPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__245, dtb__246) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__234)) Base_dErrorCatalog_dElab.C_TcError_NestedPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__247, dtb__248) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__234)) Base_dErrorCatalog_dElab.C_TcError_NestedPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__249, dtb__250, dtb__251) -> ((Base_dErrorCatalog_dElab.v_tcErr0 (Frontend_dAst.v_patSpan dtb__234)) Base_dErrorCatalog_dElab.C_TcError_NestedPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = ctx; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dList.v_reverse acc); B_dData_dTuple.f_Tuple3_t3_u2 = subpats }))
))
# 483 "Vunac/Elab/Case.vuna"
and v_bindCtorField = (fun (cname : string) (fields : string Core.t_List) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (domVal : Core_dTerm.t_Value) (cod : Core_dTerm.t_Term) (binderName : string) (binderSp : Base_dLoc.t_Span) (rest : Frontend_dAst.t_Pat Core.t_List) (acc : Core_dTerm.t_Binder Core.t_List) -> (let ctx2 = (((Elab_dTypes.v_ctxBindValue binderName) domVal) ctx) in ((((((v_bindCtorGo cname) fields) ctx2) cod) rest) (Core.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = binderName; Core_dTerm.f_Binder_binderRig = rig; Core_dTerm.f_Binder_binderSpan = binderSp }, acc)))))

# 448 "Vunac/Elab/Case.vuna"
let v_bindCtorTele = (fun (cname : string) (fields : string Core.t_List) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Term) (subpats : Frontend_dAst.t_Pat Core.t_List) -> ((((((v_bindCtorGo cname) fields) ctx) ty) subpats) Core.C_List_Nil))

# 478 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_ctorExplicitNames = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__252, dtb__253, dtb__254, dtb__255, dtb__256) -> (if dtb__253 then (v_ctorExplicitNames dtb__256) else (Core.C_List__x58__x58_ (dtb__252, (v_ctorExplicitNames dtb__256))))
  | _ -> Core.C_List_Nil
))

# 490 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_freshTeleVals = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__257, dtb__258) -> (match dtb__257 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__259; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__260 } -> (Core.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__259, (mc1 + mc2), Core.C_List_Nil)))), (((v_freshTeleVals dtb__258) mc1) (mc2 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 508 "Vunac/Elab/Case.vuna"
let v_ctorResultTerms = (fun (c : Elab_dTypes.t_DtCtor) -> (match (Core_dTerm.v_resultSpine (Elab_dTypes.v_dtCtorType c)) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__261; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__262 } -> dtb__262
  | _ -> failwith "DT: impossible branch"
))

# 495 "Vunac/Elab/Case.vuna"
let v_ctorResultVals = (fun (c : Elab_dTypes.t_DtCtor) (base : int) -> (let tele = (Elab_dTypes.v_dtCtorTelescope c) in (let env = (B_dData_dList.v_reverse (((v_freshTeleVals tele) base) 0)) in ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Core_dEval.v_eval env) t))) (v_ctorResultTerms c)))))

# 373 "Vunac/Elab/Case.vuna"
let v_ctorReachable = (fun (ec : Elab_dTypes.t_Ec) (ctor : Elab_dTypes.t_DtCtor) (idxs : Core_dTerm.t_Value Core.t_List) (depth : int) -> (match (((((v_unifyIdxListDefault ec) Core.C_List_Nil) depth) ((v_ctorResultVals ctor) depth)) idxs) with
  | Base_dDiagnostic.C_Check_OkC (dtb__263) -> true
  | Base_dDiagnostic.C_Check_ErrC (dtb__264) -> false
  | _ -> failwith "DT: impossible branch"
))

# 355 "Vunac/Elab/Case.vuna"
let v_reachableSplitOf = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (ty : Core_dTerm.t_Value) -> (let nd_uscrut3 = ((Elab_dTypes.v_forceVal ec) ty) in (match nd_uscrut3 with
  | Core_dTerm.C_Value_VNeutral (dtb__265) -> (match dtb__265 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__266, dtb__267) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__266) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__268) -> (if (Elab_dTypes.v_dtDataIsRecord dtb__268) then (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.C_DtSplit_DtSplitRecord (((B_dData_dList.v_map Elab_dTypes.v_dtFieldName) (Elab_dTypes.v_dtDataFields dtb__268)))))) else (let reachable = ((B_dData_dList.v_filter (fun (c : Elab_dTypes.t_DtCtor) -> ((((v_ctorReachable ec) c) dtb__267) depth))) (Elab_dTypes.v_dtDataCtors dtb__268)) in (match reachable with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> (B_dData_dMaybe.C_Maybe_Just ((Elab_dTypes.C_DtSplit_DtSplitData (((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName c); B_dData_dTuple.f_Tuple2_t2_u1 = (v_ctorExplicitArity (Elab_dTypes.v_dtCtorType c)) })) reachable)))))
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 435 "Vunac/Elab/Case.vuna"
let rec v_allCtorsUnsatisfiableGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtCtor Core.t_List) (mc2 : Core_dTerm.t_Value Core.t_List) (mc3 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__269, dtb__270) -> (match (((((v_unifyIdxListDefault mc0) Core.C_List_Nil) mc3) ((v_ctorResultVals dtb__269) mc3)) mc2) with
  | Base_dDiagnostic.C_Check_OkC (dtb__271) -> false
  | Base_dDiagnostic.C_Check_ErrC (dtb__272) -> ((((v_allCtorsUnsatisfiableGo mc0) dtb__270) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 432 "Vunac/Elab/Case.vuna"
let v_allCtorsUnsatisfiable = (fun (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value Core.t_List) (depth : int) -> ((((v_allCtorsUnsatisfiableGo ec) (Elab_dTypes.v_dtDataCtors dd)) idxs) depth))

# 400 "Vunac/Elab/Case.vuna"
let v_isEmptyFamilyValue = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__273) -> (match dtb__273 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__274, dtb__275) -> (if (Core.v_not (v_rigidIdxVals dtb__275)) then false else (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__274) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__276) -> ((((v_allCtorsUnsatisfiable ec) dtb__276) dtb__275) depth)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | _ -> false
)
  | _ -> false
))

# 392 "Vunac/Elab/Case.vuna"
let rec v_ctxHasEmptyBinderAt = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__277, dtb__278) -> (match dtb__277 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__279; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__280 } -> (if (((v_isEmptyFamilyValue mc0) (Elab_dTypes.v_ctxDepth mc1)) (((Elab_dTypes.v_varTypeValue mc1) mc2) dtb__280)) then true else ((((v_ctxHasEmptyBinderAt mc0) mc1) (mc2 + 1)) dtb__278))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 389 "Vunac/Elab/Case.vuna"
let v_ctxHasEmptyBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasEmptyBinderAt ec) ctx) 0) (ctx).Elab_dTypes.f_Ctx_ctxItems))

# 269 "Vunac/Elab/Case.vuna"
let v_branchAfterUnify = (fun (ec : Elab_dTypes.t_Ec) (branchCtx : Elab_dTypes.t_Ctx) (refs : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if ((v_ctxHasEmptyBinder ec) ((Elab_dTypes.v_ctxRefine branchCtx) refs)) then C_BranchVerdict_BranchImpossibleEmptyCtx else C_BranchVerdict_BranchOk))

# 505 "Vunac/Elab/Case.vuna"
let v_ctorResultValsIn = (fun (ctx : Elab_dTypes.t_Ctx) (c : Elab_dTypes.t_DtCtor) -> ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dTypes.v_evalCtx ctx) t))) (v_ctorResultTerms c)))

# 276 "Vunac/Elab/Case.vuna"
let v_branchVerdict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (idxs : Core_dTerm.t_Value Core.t_List) (ctor : Elab_dTypes.t_DtCtor) -> ((Base_dCheck.v_bind (((((v_bindCtorTele (Elab_dTypes.v_dtCtorName ctor)) (v_ctorExplicitNames (Elab_dTypes.v_dtCtorType ctor))) ctx) (Elab_dTypes.v_dtCtorType ctor)) (v_wildArgs (v_ctorExplicitArity (Elab_dTypes.v_dtCtorType ctor))))) (fun (p : (Elab_dTypes.t_Ctx, Core_dTerm.t_Binder Core.t_List, Frontend_dAst.t_Pat Core.t_List) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__281; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__282; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__283 } -> (if (Elab_dMeta.v_nonEmpty dtb__283) then (Base_dDiagnostic.v_icInternal "case coverage: constructor telescope arity mismatch") else (match (((((v_unifyIdxListDefault ec) Core.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__281)) ((v_ctorResultValsIn dtb__281) ctor)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue Core.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__284) -> (if ((dtb__284).Base_dDiagnostic.f_Diagnostic_diagCode = (Base_dErrorCatalog_dElab.v_tcCode Base_dErrorCatalog_dElab.C_TcError_IndexFuel)) then (Base_dDiagnostic.C_Check_OkC (C_BranchVerdict_BranchOk)) else (Base_dDiagnostic.C_Check_OkC (C_BranchVerdict_BranchImpossibleIndex)))
  | Base_dDiagnostic.C_Check_OkC (dtb__285) -> (Base_dDiagnostic.C_Check_OkC ((((v_branchAfterUnify ec) dtb__281) dtb__285)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))

# 292 "Vunac/Elab/Case.vuna"
let v_branchReachable = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (idxs : Core_dTerm.t_Value Core.t_List) (ctor : Elab_dTypes.t_DtCtor) -> ((Base_dCheck.v_bind ((((v_branchVerdict ctx) ec) idxs) ctor)) (fun (v : t_BranchVerdict) -> (Base_dDiagnostic.C_Check_OkC ((v_branchIsReachable v))))))

# 345 "Vunac/Elab/Case.vuna"
let rec v_firstColumnCoverGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value Core.t_List) (mc3 : Elab_dTypes.t_DtCtor Core.t_List) (mc4 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc5 : string Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__286, dtb__287) -> ((Base_dCheck.v_bind ((((v_branchReachable mc0) mc1) mc2) dtb__286)) (fun (ok : bool) -> ((((((v_firstColumnCoverGo mc0) mc1) mc2) dtb__287) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtCtorName dtb__286); B_dData_dTuple.f_Tuple2_t2_u1 = (v_ctorExplicitArity (Elab_dTypes.v_dtCtorType dtb__286)) }, mc4))) (if ok then (Core.C_List__x58__x58_ ((Elab_dTypes.v_dtCtorName dtb__286), mc5)) else mc5))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dList.v_reverse mc5) }))))
  | _ -> failwith "DT: impossible branch"
))

# 333 "Vunac/Elab/Case.vuna"
let v_firstColumnCover = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) -> (let nd_uscrut3 = ((((v_firstColumnEnv (bi_natFromInt 512)) ec) ctx) ty) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__288) -> (match dtb__288 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__289; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__290 } -> (let nd_uscrut10 = ((Elab_dTypes.v_forceVal ec) dtb__290) in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__291) -> (match dtb__291 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__292, dtb__293) -> (match ((Elab_dMeta.v_dtDataLookupEc ec) dtb__292) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Just (dtb__294) -> ((((((v_firstColumnCoverGo dtb__289) ec) dtb__293) (Elab_dTypes.v_dtDataCtors dtb__294)) Core.C_List_Nil) Core.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 522 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_teleValsFrom = (fun (low : int) (k : int) -> (if (k <= 0) then Core.C_List_Nil else (Core.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_tele", low, Core.C_List_Nil)))), ((v_teleValsFrom (low + 1)) (k - 1))))))

# 516 "Vunac/Elab/Case.vuna"
let v_ctorValueIn = (fun (ctx : Elab_dTypes.t_Ctx) (c : Elab_dTypes.t_DtCtor) -> (Core_dTerm.C_Value_VCon ((Elab_dTypes.v_dtCtorName c), ((v_teleValsFrom ((Elab_dTypes.v_ctxDepth ctx) - (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope c)))) (Core.v_toInt (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope c)))))))

# 534 "Vunac/Elab/Case.vuna"
let v_reflectScrutinee = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (refs : (int, Core_dTerm.t_Value) B_dData_dTuple.t_Tuple2 Core.t_List) (ctorVal : Core_dTerm.t_Value) (scrutVal : Core_dTerm.t_Value) -> (match ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue refs) Core_dTerm.v_defaultFuel) scrutVal)) with
  | Core_dTerm.C_Value_VNeutral (dtb__295) -> (let nd_uscrut6 = dtb__295 in (match nd_uscrut6 with
  | Core_dTerm.C_Neutral_NVar (dtb__296, dtb__297, dtb__298) -> (match dtb__298 with
  | Core.C_List_Nil -> ((((((v_unifyIdx ec) refs) depth) Core_dTerm.v_defaultFuel) (Core_dTerm.C_Value_VNeutral (dtb__295))) ctorVal)
  | _ -> (Base_dDiagnostic.C_Check_OkC (refs))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC (refs))
))
  | _ -> (Base_dDiagnostic.C_Check_OkC (refs))
))

# 553 "Vunac/Elab/Case.vuna"
let v_patIrrefutable = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 556 "Vunac/Elab/Case.vuna"
let rec v_patsAllIrrefutable = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__299, dtb__300) -> (if (v_patIrrefutable dtb__299) then (v_patsAllIrrefutable dtb__300) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 560 "Vunac/Elab/Case.vuna"
let rec v_ctorHeadCovered = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__301, dtb__302) -> (match dtb__301 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__303; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__304 } -> (match dtb__303 with
  | Frontend_dAst.C_Pat_PCon (dtb__305, dtb__306, dtb__307) -> (if (if (dtb__305 = mc0) then (v_patsAllIrrefutable dtb__306) else false) then true else ((v_ctorHeadCovered mc0) dtb__302))
  | _ -> ((v_ctorHeadCovered mc0) dtb__302)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 571 "Vunac/Elab/Case.vuna"
let v_litPatEq = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__308, dtb__309) -> (match mc1 with
  | Frontend_dAst.C_Pat_PStr (dtb__310, dtb__311) -> (dtb__308 = dtb__310)
  | _ -> false
)
  | Frontend_dAst.C_Pat_PInt (dtb__312, dtb__313) -> (match mc1 with
  | Frontend_dAst.C_Pat_PInt (dtb__314, dtb__315) -> (dtb__312 = dtb__314)
  | _ -> false
)
  | _ -> false
))

# 567 "Vunac/Elab/Case.vuna"
let rec v_litHeadCovered = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__316, dtb__317) -> (match dtb__316 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__318; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__319 } -> (if ((v_litPatEq mc0) dtb__318) then true else ((v_litHeadCovered mc0) dtb__317))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 582 "Vunac/Elab/Case.vuna"
let v_litLabel = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__320, dtb__321) -> (String.concat "" ["\""; dtb__320; "\""])
  | Frontend_dAst.C_Pat_PInt (dtb__322, dtb__323) -> (string_of_int dtb__322)
  | _ -> ""
))

# 591 "Vunac/Elab/Case.vuna"
let rec v_stripAsPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__324, dtb__325, dtb__326) -> (v_stripAsPat dtb__325)
  | _ -> mc0
))

# 596 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_stripAsPats = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__327, dtb__328) -> (match dtb__327 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__329; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__330 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_stripAsPat dtb__329); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__330 }, (v_stripAsPats dtb__328)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 649 "Vunac/Elab/Case.vuna"
let rec v_hasLitHead = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__331, dtb__332) -> (match dtb__331 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__333; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__334 } -> (match dtb__333 with
  | Frontend_dAst.C_Pat_PInt (dtb__335, dtb__336) -> true
  | Frontend_dAst.C_Pat_PStr (dtb__337, dtb__338) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__339, dtb__340) -> (v_hasLitHead dtb__332)
  | Frontend_dAst.C_Pat_PAs (dtb__341, dtb__342, dtb__343) -> (v_hasLitHead dtb__332)
  | Frontend_dAst.C_Pat_PWild (dtb__344) -> (v_hasLitHead dtb__332)
  | Frontend_dAst.C_Pat_PCon (dtb__345, dtb__346, dtb__347) -> (v_hasLitHead dtb__332)
  | Frontend_dAst.C_Pat_PRecord (dtb__348, dtb__349, dtb__350) -> (v_hasLitHead dtb__332)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 664 "Vunac/Elab/Case.vuna"
let[@tail_mod_cons] rec v_altNames = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__351, dtb__352) -> (match dtb__351 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__353; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__354 } -> (match dtb__353 with
  | Frontend_dAst.C_Pat_PCon (dtb__355, dtb__356, dtb__357) -> (Core.C_List__x58__x58_ (dtb__355, (v_altNames dtb__352)))
  | _ -> (v_altNames dtb__352)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 671 "Vunac/Elab/Case.vuna"
let rec v_hasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__358, dtb__359) -> (match dtb__358 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__360; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__361 } -> (match dtb__360 with
  | Frontend_dAst.C_Pat_PVar (dtb__362, dtb__363) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__364) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__365, dtb__366, dtb__367) -> (v_hasCatchAll dtb__359)
  | Frontend_dAst.C_Pat_PCon (dtb__368, dtb__369, dtb__370) -> (v_hasCatchAll dtb__359)
  | Frontend_dAst.C_Pat_PInt (dtb__371, dtb__372) -> (v_hasCatchAll dtb__359)
  | Frontend_dAst.C_Pat_PStr (dtb__373, dtb__374) -> (v_hasCatchAll dtb__359)
  | Frontend_dAst.C_Pat_PRecord (dtb__375, dtb__376, dtb__377) -> (v_hasCatchAll dtb__359)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 684 "Vunac/Elab/Case.vuna"
let rec v_catchAllSpan = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__378, dtb__379) -> (match dtb__378 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (match dtb__380 with
  | Frontend_dAst.C_Pat_PVar (dtb__382, dtb__383) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__383)))
  | Frontend_dAst.C_Pat_PWild (dtb__384) -> (B_dData_dMaybe.C_Maybe_Just ((Frontend_dAst.v_nodeRefSpan dtb__384)))
  | _ -> (v_catchAllSpan dtb__379)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 706 "Vunac/Elab/Case.vuna"
let rec v_anyNestedArg = (fun (mc0 : Frontend_dAst.t_Pat Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__385, dtb__386) -> (match dtb__385 with
  | Frontend_dAst.C_Pat_PVar (dtb__387, dtb__388) -> (v_anyNestedArg dtb__386)
  | Frontend_dAst.C_Pat_PWild (dtb__389) -> (v_anyNestedArg dtb__386)
  | Frontend_dAst.C_Pat_PAs (dtb__390, dtb__391, dtb__392) -> true
  | Frontend_dAst.C_Pat_PCon (dtb__393, dtb__394, dtb__395) -> true
  | Frontend_dAst.C_Pat_PInt (dtb__396, dtb__397) -> true
  | Frontend_dAst.C_Pat_PStr (dtb__398, dtb__399) -> true
  | Frontend_dAst.C_Pat_PRecord (dtb__400, dtb__401, dtb__402) -> true
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 702 "Vunac/Elab/Case.vuna"
let v_nestedInPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PCon (dtb__403, dtb__404, dtb__405) -> (v_anyNestedArg dtb__404)
  | _ -> false
))

# 698 "Vunac/Elab/Case.vuna"
let rec v_anyNestedPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__406, dtb__407) -> (match dtb__406 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__408; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__409 } -> (if (v_nestedInPat dtb__408) then true else (v_anyNestedPat dtb__407))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 740 "Vunac/Elab/Case.vuna"
let rec v_missingCtors = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value Core.t_List) (mc3 : string Core.t_List) (mc4 : Elab_dTypes.t_DtCtor Core.t_List) -> (match mc4 with
  | Core.C_List__x58__x58_ (dtb__410, dtb__411) -> (if ((B_dData_dList.v_memName (Elab_dTypes.v_dtCtorName dtb__410)) mc3) then (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__411) else ((Base_dCheck.v_bind ((((v_branchReachable mc0) mc1) mc2) dtb__410)) (fun (reachable : bool) -> (if reachable then ((Base_dCheck.v_bind (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__411)) (fun (tail : (string, Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (Base_dDiagnostic.C_Check_OkC ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Frontend_dAst.v_ctorDisplayName (Elab_dTypes.v_dtCtorName dtb__410)); B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__410).Elab_dTypes.f_DtCtor_dtCtorSpan }, tail)))))) else (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__411)))))
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 734 "Vunac/Elab/Case.vuna"
let v_checkCovered = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_udd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value Core.t_List) (written : string Core.t_List) (_ualts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (sp : Base_dLoc.t_Span) (ctors : Elab_dTypes.t_DtCtor Core.t_List) -> ((Base_dCheck.v_bind (((((v_missingCtors ctx) ec) idxs) written) ctors)) (fun (missing : (string, Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if ((B_dData_dList.v_length missing) = 0) then (Base_dDiagnostic.C_Check_OkC (Elab_dCoverage.C_CoverVerdict_CoverProved)) else ((Base_dErrorCatalog_dElab.v_tcCoverageMissing sp) missing)))))

# 730 "Vunac/Elab/Case.vuna"
let v_checkCoverage = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value Core.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (sp : Base_dLoc.t_Span) -> ((((((((v_checkCovered ctx) ec) dd) idxs) (v_altNames alts)) alts) sp) (Elab_dTypes.v_dtDataCtors dd)))

# 751 "Vunac/Elab/Case.vuna"
let v_checkCaseDone = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value Core.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (_uexpected : Core_dTerm.t_Value) (sp : Base_dLoc.t_Span) (scrutTerm : Core_dTerm.t_Term) (altTerms : Core_dTerm.t_CaseAlt Core.t_List) -> (if (v_hasCatchAll alts) then (if ((B_dData_dList.v_length (v_altNames alts)) < 2) then (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dTuple.f_Tuple2_t2_u1 = ec })) else ((Base_dCheck.v_bind (((((v_missingCtors ctx) ec) idxs) (v_altNames alts)) (Elab_dTypes.v_dtDataCtors dd))) (fun (missing : (string, Base_dLoc.t_Span B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match missing with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | _ -> (match (v_catchAllSpan alts) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__412) -> (let ec1 = ((((((Elab_dUsage.v_warnAt2Mod ec) (fun (d : Base_dDiagnostic.t_Diagnostic) -> d)) dtb__412) (Base_dErrorCatalog_dUsage.C_WarnError_CatchAllHidesCtor ((Elab_dTypes.v_dtDataName dd), ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) missing))))) (Elab_dTypes.v_dtDataName dd)) ((B_dData_dString.v_join ", ") ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) missing))) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dTuple.f_Tuple2_t2_u1 = ec1 })))
  | _ -> failwith "DT: impossible branch"
)
)))) else ((Base_dCheck.v_bind ((((((v_checkCoverage ctx) ec) dd) idxs) alts) sp)) (fun (_u : Elab_dCoverage.t_CoverVerdict) -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dTuple.f_Tuple2_t2_u1 = ec }))))))

# 774 "Vunac/Elab/Case.vuna"
let v_branchRemovalSpan = (fun (patSpan : Base_dLoc.t_Span) (body : Frontend_dAst.t_Expr) -> { Base_dLoc.f_Span_spanFile = (Base_dLoc.v_spanFile patSpan); Base_dLoc.f_Span_spanStartLine = (Base_dLoc.v_spanStartLine patSpan); Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = ((Base_dLoc.v_spanEndLine (Frontend_dAst.v_exprSpan body)) + 1); Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = ((Base_dLoc.v_spanStartOffset patSpan) - ((Base_dLoc.v_spanStartCol patSpan) - 1)); Base_dLoc.f_Span_spanEndOffset = (Base_dLoc.v_spanEndOffset (Frontend_dAst.v_exprSpan body)) })

# 786 "Vunac/Elab/Case.vuna"
let v_removeBranchSuggest = (fun (title : string) (patSpan : Base_dLoc.t_Span) (body : Frontend_dAst.t_Expr) (d : Base_dDiagnostic.t_Diagnostic) -> ((Base_dDiagnostic.v_withSuggestion { Base_dDiagnostic.f_Suggestion_suggestionTitle = title; Base_dDiagnostic.f_Suggestion_suggestionApplicability = Base_dDiagnostic.C_Applicability_MachineApplicable; Base_dDiagnostic.f_Suggestion_suggestionEdits = (Core.C_List__x58__x58_ ({ Base_dDiagnostic.f_DiagEdit_editSpan = ((v_branchRemovalSpan patSpan) body); Base_dDiagnostic.f_DiagEdit_editNewText = "" }, Core.C_List_Nil)) }) d))

# 639 "Vunac/Elab/Case.vuna"
let v_checkCatchAll = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2) (mc3 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (mc4 : Base_dLoc.t_Span) -> (match mc3 with
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }))
  | _ -> (if (v_hasLitHead mc3) then (let ec1 = ((((Elab_dUsage.v_warnAt0Mod mc0) (((v_removeBranchSuggest "remove unreachable branch") mc4) (B_dData_dTuple_dOps.v_secondOf mc2))) mc4) Base_dErrorCatalog_dUsage.C_WarnError_WarnBranchAfterCatchAll) in (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = ec1 }))) else ((Base_dErrorCatalog_dElab.v_tcErr0 mc4) Base_dErrorCatalog_dElab.C_TcError_CatchAllNotLast))
))

# 604 "Vunac/Elab/Case.vuna"
let rec v_checkCaseAltsGo = (fun (ec : Elab_dTypes.t_Ec) (prevs : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (let nd_uscrut3 = alts in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__413, dtb__414) -> (match dtb__413 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 } -> (match dtb__415 with
  | Frontend_dAst.C_Pat_PCon (dtb__417, dtb__418, dtb__419) -> (if ((v_ctorHeadCovered dtb__417) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant constructor branch") (Frontend_dAst.v_nodeRefSpan dtb__419)) dtb__416)) (Frontend_dAst.v_nodeRefSpan dtb__419)) (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantCtorBranch (dtb__417))) dtb__417) in (((v_checkCaseAltsGo ec1) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414)) else (((v_checkCaseAltsGo ec) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414))
  | Frontend_dAst.C_Pat_PInt (dtb__420, dtb__421) -> (if ((v_litHeadCovered dtb__415) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant literal branch") (Frontend_dAst.v_nodeRefSpan dtb__421)) dtb__416)) (Frontend_dAst.v_nodeRefSpan dtb__421)) (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch ((v_litLabel dtb__415)))) (v_litLabel dtb__415)) in (((v_checkCaseAltsGo ec1) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414)) else (((v_checkCaseAltsGo ec) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414))
  | Frontend_dAst.C_Pat_PStr (dtb__422, dtb__423) -> (if ((v_litHeadCovered dtb__415) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant literal branch") (Frontend_dAst.v_nodeRefSpan dtb__423)) dtb__416)) (Frontend_dAst.v_nodeRefSpan dtb__423)) (Base_dErrorCatalog_dUsage.C_WarnError_WarnRedundantLiteralBranch ((v_litLabel dtb__415)))) (v_litLabel dtb__415)) in (((v_checkCaseAltsGo ec1) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414)) else (((v_checkCaseAltsGo ec) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414))
  | Frontend_dAst.C_Pat_PAs (dtb__424, dtb__425, dtb__426) -> (((v_checkCaseAltsGo ec) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414)
  | Frontend_dAst.C_Pat_PVar (dtb__427, dtb__428) -> (((((v_checkCatchAll ec) prevs) { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }) dtb__414) (Frontend_dAst.v_nodeRefSpan dtb__428))
  | Frontend_dAst.C_Pat_PWild (dtb__429) -> (((((v_checkCatchAll ec) prevs) { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }) dtb__414) (Frontend_dAst.v_nodeRefSpan dtb__429))
  | Frontend_dAst.C_Pat_PRecord (dtb__430, dtb__431, dtb__432) -> (((v_checkCaseAltsGo ec) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__415; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__416 }, prevs))) dtb__414)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (Base_dDiagnostic.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = 0; B_dData_dTuple.f_Tuple2_t2_u1 = ec }))
  | _ -> failwith "DT: impossible branch"
)))

# 601 "Vunac/Elab/Case.vuna"
let v_checkCaseAltsFlat = (fun (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dTuple.t_Tuple2 Core.t_List) -> (((v_checkCaseAltsGo ec) Core.C_List_Nil) (v_stripAsPats alts)))

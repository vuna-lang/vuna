open Vuna_runtime
type t_BranchVerdict = C_BranchVerdict_BranchOk | C_BranchVerdict_BranchImpossibleIndex | C_BranchVerdict_BranchImpossibleEmptyCtx

# 44 "Vuna/Compiler/Elab/Case.vuna"
let v_unifyErr = (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_ImpossibleBranchIndex) B_dData_dVec.C_Vec_Nil)))

# 76 "Vuna/Compiler/Elab/Case.vuna"
let v_idxFuelMax = 1000000

# 122 "Vuna/Compiler/Elab/Case.vuna"
let v_idxIsNatCtor = (fun (c : string) -> (if (c = Base_dIntrinsics.v_natZeroCtor) then true else (c = Base_dIntrinsics.v_natSuccCtor)))

# 113 "Vuna/Compiler/Elab/Case.vuna"
let rec v_idxIsNatHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VApp (dtb__0, dtb__1) -> (v_idxIsNatHead dtb__0)
  | Core_dTerm.C_Value_VNeutral (dtb__2) -> (match dtb__2 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__3, dtb__4) -> (v_idxIsNatCtor dtb__3)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__5, dtb__6) -> (v_idxIsNatCtor dtb__5)
  | _ -> false
))

# 165 "Vuna/Compiler/Elab/Case.vuna"
let v_idxIsNatSuccHead = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__7) -> (match dtb__7 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__8, dtb__9) -> (dtb__8 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
)
  | Core_dTerm.C_Value_VCon (dtb__10, dtb__11) -> (dtb__10 = Base_dIntrinsics.v_natSuccCtor)
  | _ -> false
))

# 129 "Vuna/Compiler/Elab/Case.vuna"
let rec v_idxNatPrefixGo = (fun (fuel : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then 100000 else (match v with
  | Core_dTerm.C_Value_VCon (dtb__12, dtb__13) -> (if (dtb__12 = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut4 = dtb__13 in (match nd_uscrut4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__14, dtb__15) -> (match dtb__15 with
  | B_dData_dList.C_List_Nil -> (1 + ((v_idxNatPrefixGo (fuel - 1)) dtb__14))
  | _ -> 0
)
  | _ -> 0
)) else 0)
  | Core_dTerm.C_Value_VNeutral (dtb__16) -> (match dtb__16 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__17, dtb__18) -> (if (dtb__17 = Base_dIntrinsics.v_natSuccCtor) then (let nd_uscrut5 = dtb__18 in (match nd_uscrut5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__19, dtb__20) -> (match dtb__20 with
  | B_dData_dList.C_List_Nil -> (1 + ((v_idxNatPrefixGo (fuel - 1)) dtb__19))
  | _ -> 0
)
  | _ -> 0
)) else 0)
  | _ -> 0
)
  | Core_dTerm.C_Value_VApp (dtb__21, dtb__22) -> (if (v_idxIsNatSuccHead dtb__21) then (1 + ((v_idxNatPrefixGo (fuel - 1)) dtb__22)) else 0)
  | Core_dTerm.C_Value_VType (dtb__23) -> 0
  | Core_dTerm.C_Value_VPi (dtb__24, dtb__25, dtb__26, dtb__27, dtb__28) -> 0
  | Core_dTerm.C_Value_VLam (dtb__29, dtb__30, dtb__31) -> 0
  | Core_dTerm.C_Value_VMeta (dtb__32, dtb__33) -> 0
  | Core_dTerm.C_Value_VCase (dtb__34, dtb__35) -> 0
  | Core_dTerm.C_Value_VProj (dtb__36, dtb__37, dtb__38, dtb__39, dtb__40) -> 0
  | Core_dTerm.C_Value_VInt (dtb__41) -> 0
  | Core_dTerm.C_Value_VStr (dtb__42) -> 0
  | Core_dTerm.C_Value_VBool (dtb__43) -> 0
  | Core_dTerm.C_Value_VIf (dtb__44, dtb__45, dtb__46) -> 0
  | Core_dTerm.C_Value_VFloat (dtb__47) -> 0
  | _ -> failwith "DT: impossible branch"
)))

# 126 "Vuna/Compiler/Elab/Case.vuna"
let v_idxNatPrefixDepth = (fun (v : Core_dTerm.t_Value) -> ((v_idxNatPrefixGo 100000) v))

# 79 "Vuna/Compiler/Elab/Case.vuna"
let rec v_idxNatDepthOfList = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__48, dtb__49) -> (let d = (v_idxNatDepthNear dtb__48) in (let r = (v_idxNatDepthOfList dtb__49) in (if (d >= r) then d else r)))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 89 "Vuna/Compiler/Elab/Case.vuna"
and v_idxNatDepthNear = (fun (v : Core_dTerm.t_Value) -> (if (v_idxIsNatHead v) then (v_idxNatPrefixDepth v) else (match v with
  | Core_dTerm.C_Value_VCon (dtb__50, dtb__51) -> (v_idxNatDepthOfList dtb__51)
  | Core_dTerm.C_Value_VNeutral (dtb__52) -> (match dtb__52 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__53, dtb__54) -> (v_idxNatDepthOfList dtb__54)
  | Core_dTerm.C_Neutral_NVar (dtb__55, dtb__56, dtb__57) -> (v_idxNatDepthOfList dtb__57)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VApp (dtb__58, dtb__59) -> (if (v_idxIsNatHead dtb__59) then (v_idxNatPrefixDepth dtb__59) else 0)
  | Core_dTerm.C_Value_VType (dtb__60) -> 0
  | Core_dTerm.C_Value_VPi (dtb__61, dtb__62, dtb__63, dtb__64, dtb__65) -> 0
  | Core_dTerm.C_Value_VLam (dtb__66, dtb__67, dtb__68) -> 0
  | Core_dTerm.C_Value_VMeta (dtb__69, dtb__70) -> 0
  | Core_dTerm.C_Value_VCase (dtb__71, dtb__72) -> 0
  | Core_dTerm.C_Value_VProj (dtb__73, dtb__74, dtb__75, dtb__76, dtb__77) -> 0
  | Core_dTerm.C_Value_VInt (dtb__78) -> 0
  | Core_dTerm.C_Value_VStr (dtb__79) -> 0
  | Core_dTerm.C_Value_VBool (dtb__80) -> 0
  | Core_dTerm.C_Value_VIf (dtb__81, dtb__82, dtb__83) -> 0
  | Core_dTerm.C_Value_VFloat (dtb__84) -> 0
  | _ -> failwith "DT: impossible branch"
)))

# 70 "Vuna/Compiler/Elab/Case.vuna"
let v_idxFuelFor = (fun (xs : Core_dTerm.t_Value B_dData_dList.t_List) (ys : Core_dTerm.t_Value B_dData_dList.t_List) -> (let need = (512 + (4 * ((v_idxNatDepthOfList xs) + (v_idxNatDepthOfList ys)))) in (if (need > v_idxFuelMax) then v_idxFuelMax else need)))

# 228 "Vuna/Compiler/Elab/Case.vuna"
let v_occursFreshLevel = (fun (depth : int) (lvl : int) -> (if (depth = lvl) then (lvl + 1) else depth))

# 201 "Vuna/Compiler/Elab/Case.vuna"
let rec v_occursLevel = (fun (fuel : int) (depth : int) (lvl : int) (v : Core_dTerm.t_Value) -> (if (fuel <= 0) then true else (match v with
  | Core_dTerm.C_Value_VNeutral (dtb__85) -> (match dtb__85 with
  | Core_dTerm.C_Neutral_NVar (dtb__86, dtb__87, dtb__88) -> (if (dtb__87 = lvl) then true else ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__88))
  | Core_dTerm.C_Neutral_NGlobal (dtb__89, dtb__90) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__90)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VPi (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__94) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) ((Core_dEval.v_applyClosure dtb__95) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_occurs", ((v_occursFreshLevel depth) lvl), B_dData_dList.C_List_Nil)))))))
  | Core_dTerm.C_Value_VLam (dtb__96, dtb__97, dtb__98) -> ((((v_occursLevel (fuel - 1)) depth) lvl) ((Core_dEval.v_applyClosure dtb__98) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_occurs", ((v_occursFreshLevel depth) lvl), B_dData_dList.C_List_Nil))))))
  | Core_dTerm.C_Value_VMeta (dtb__99, dtb__100) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__100)
  | Core_dTerm.C_Value_VCon (dtb__101, dtb__102) -> ((((v_occursLevelList (fuel - 1)) depth) lvl) dtb__102)
  | Core_dTerm.C_Value_VApp (dtb__103, dtb__104) -> (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__103) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__104))
  | Core_dTerm.C_Value_VCase (dtb__105, dtb__106) -> ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__105)
  | Core_dTerm.C_Value_VProj (dtb__107, dtb__108, dtb__109, dtb__110, dtb__111) -> ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__107)
  | Core_dTerm.C_Value_VIf (dtb__112, dtb__113, dtb__114) -> (if (if ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__112) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__113)) then true else ((((v_occursLevel (fuel - 1)) depth) lvl) dtb__114))
  | Core_dTerm.C_Value_VType (dtb__115) -> false
  | Core_dTerm.C_Value_VInt (dtb__116) -> false
  | Core_dTerm.C_Value_VStr (dtb__117) -> false
  | Core_dTerm.C_Value_VFloat (dtb__118) -> false
  | Core_dTerm.C_Value_VBool (dtb__119) -> false
  | _ -> failwith "DT: impossible branch"
)))
# 231 "Vuna/Compiler/Elab/Case.vuna"
and v_occursLevelList = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__120, dtb__121) -> (if ((((v_occursLevel (mc0 - 1)) mc1) mc2) dtb__120) then true else ((((v_occursLevelList (mc0 - 1)) mc1) mc2) dtb__121))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 238 "Vuna/Compiler/Elab/Case.vuna"
let v_occursFuel = 1000000

# 286 "Vuna/Compiler/Elab/Case.vuna"
let v_unifyIdxConv = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (match (((((Core_dConv.v_conv (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) depth) a) b) with
  | Base_dDiag.C_Check_OkC (dtb__122) -> (Base_dDiag.C_Check_OkC (acc))
  | Base_dDiag.C_Check_ErrC (dtb__123) -> v_unifyErr
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Compiler/Elab/Case.vuna"
let rec v_unifyIdxList = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (fuel : int) (xs : Core_dTerm.t_Value B_dData_dList.t_List) (ys : Core_dTerm.t_Value B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_IndexFuel) B_dData_dVec.C_Vec_Nil))) else ((((((v_unifyIdxListGo ec) acc) depth) fuel) xs) ys)))
# 52 "Vuna/Compiler/Elab/Case.vuna"
and v_unifyIdxListGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : int) (mc3 : int) (mc4 : Core_dTerm.t_Value B_dData_dList.t_List) (mc5 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__124, dtb__125) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__126, dtb__127) -> ((Base_dCommon.v_bind ((((((v_unifyIdx mc0) mc1) mc2) (mc3 - 1)) dtb__124) dtb__126)) (fun (acc2 : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> ((((((v_unifyIdxList mc0) acc2) mc2) (mc3 - 1)) dtb__125) dtb__127)))
  | _ -> v_unifyErr
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (mc1))
  | _ -> v_unifyErr
)
  | _ -> failwith "DT: impossible branch"
))
# 174 "Vuna/Compiler/Elab/Case.vuna"
and v_unifyIdx = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg Base_dDiagnostics_dTc.C_TcErr_IndexFuel) B_dData_dVec.C_Vec_Nil))) else (let a2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue acc) Core_dTerm.v_defaultFuel) a)) in (let b2 = ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue acc) Core_dTerm.v_defaultFuel) b)) in (let nd_uscrut8 = a2 in (match nd_uscrut8 with
  | Core_dTerm.C_Value_VNeutral (dtb__128) -> (match dtb__128 with
  | Core_dTerm.C_Neutral_NVar (dtb__129, dtb__130, dtb__131) -> (match dtb__131 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut14 = b2 in (match nd_uscrut14 with
  | Core_dTerm.C_Value_VNeutral (dtb__132) -> (match dtb__132 with
  | Core_dTerm.C_Neutral_NVar (dtb__133, dtb__134, dtb__135) -> (match dtb__135 with
  | B_dData_dList.C_List_Nil -> (if (dtb__130 = dtb__134) then (Base_dDiag.C_Check_OkC (acc)) else (if (dtb__130 < dtb__134) then (if ((((v_occursLevel v_occursFuel) depth) dtb__134) a2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__134; B_dData_dPair.f_Pair_second = a2 }, acc))))) else (if ((((v_occursLevel v_occursFuel) depth) dtb__130) b2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = b2 }, acc)))))))
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__130) b2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = b2 }, acc)))))
)
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__130) b2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = b2 }, acc)))))
)
  | _ -> (if ((((v_occursLevel v_occursFuel) depth) dtb__130) b2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__130; B_dData_dPair.f_Pair_second = b2 }, acc)))))
))
  | _ -> (let nd_uscrut13 = b2 in (match nd_uscrut13 with
  | Core_dTerm.C_Value_VNeutral (dtb__136) -> (match dtb__136 with
  | Core_dTerm.C_Neutral_NVar (dtb__137, dtb__138, dtb__139) -> (match dtb__139 with
  | B_dData_dList.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__138) a2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__138; B_dData_dPair.f_Pair_second = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
)
  | _ -> (let nd_uscrut10 = b2 in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__140) -> (match dtb__140 with
  | Core_dTerm.C_Neutral_NVar (dtb__141, dtb__142, dtb__143) -> (match dtb__143 with
  | B_dData_dList.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__142) a2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__142; B_dData_dPair.f_Pair_second = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
)
  | _ -> (let nd_uscrut9 = b2 in (match nd_uscrut9 with
  | Core_dTerm.C_Value_VNeutral (dtb__144) -> (match dtb__144 with
  | Core_dTerm.C_Neutral_NVar (dtb__145, dtb__146, dtb__147) -> (match dtb__147 with
  | B_dData_dList.C_List_Nil -> (if ((((v_occursLevel v_occursFuel) depth) dtb__146) a2) then v_unifyErr else (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__146; B_dData_dPair.f_Pair_second = a2 }, acc)))))
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
)
  | _ -> ((((((v_unifyIdxRigid ec) acc) depth) (fuel - 1)) a2) b2)
))
))))))
# 242 "Vuna/Compiler/Elab/Case.vuna"
and v_unifyIdxRigid = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (fuel : int) (a : Core_dTerm.t_Value) (b : Core_dTerm.t_Value) -> (if (fuel <= 0) then v_unifyErr else (let nd_uscrut6 = a in (match nd_uscrut6 with
  | Core_dTerm.C_Value_VIf (dtb__148, dtb__149, dtb__150) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VProj (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VCase (dtb__156, dtb__157) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VApp (dtb__158, dtb__159) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VMeta (dtb__160, dtb__161) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VNeutral (dtb__162) -> (match dtb__162 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__163, dtb__164) -> (let nd_uscrut10 = b in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__165) -> (match dtb__165 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__166, dtb__167) -> (if (dtb__163 = dtb__166) then ((((((v_unifyIdxList ec) acc) depth) (fuel - 1)) dtb__164) dtb__167) else (((((v_unifyIdxConv ec) acc) depth) a) b))
  | _ -> (((((v_unifyIdxConv ec) acc) depth) a) b)
)
  | _ -> (((((v_unifyIdxConv ec) acc) depth) a) b)
))
  | _ -> (((((v_unifyIdxConv ec) acc) depth) a) b)
)
  | Core_dTerm.C_Value_VLam (dtb__168, dtb__169, dtb__170) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VPi (dtb__171, dtb__172, dtb__173, dtb__174, dtb__175) -> (((((v_unifyIdxConv ec) acc) depth) a) b)
  | Core_dTerm.C_Value_VBool (dtb__176) -> (match b with
  | Core_dTerm.C_Value_VBool (dtb__177) -> (if (((B_dTrait_dEq.v__x61__x61_ B_dTrait_dEq.v_Eq_u018fc178ff3df1b4_uBase_x36_46_x36_Data_x36_46_x36_Bool_x36_46_x36_Bool) dtb__176) dtb__177) then (Base_dDiag.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VFloat (dtb__178) -> (match b with
  | Core_dTerm.C_Value_VFloat (dtb__179) -> (if (dtb__178 = dtb__179) then (Base_dDiag.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VStr (dtb__180) -> (match b with
  | Core_dTerm.C_Value_VStr (dtb__181) -> (if (dtb__180 = dtb__181) then (Base_dDiag.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VInt (dtb__182) -> (match b with
  | Core_dTerm.C_Value_VInt (dtb__183) -> (if (dtb__182 = dtb__183) then (Base_dDiag.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VType (dtb__184) -> (match b with
  | Core_dTerm.C_Value_VType (dtb__185) -> (if ((Core_dTerm.v_levelEq dtb__184) dtb__185) then (Base_dDiag.C_Check_OkC (acc)) else v_unifyErr)
  | _ -> v_unifyErr
)
  | Core_dTerm.C_Value_VCon (dtb__186, dtb__187) -> (match b with
  | Core_dTerm.C_Value_VCon (dtb__188, dtb__189) -> (if (dtb__186 = dtb__188) then ((((((v_unifyIdxList ec) acc) depth) (fuel - 1)) dtb__187) dtb__189) else v_unifyErr)
  | _ -> v_unifyErr
)
  | _ -> failwith "DT: impossible branch"
))))

# 67 "Vuna/Compiler/Elab/Case.vuna"
let v_unifyIdxListSized = (fun (ec : Elab_dTypes.t_Ec) (acc : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (depth : int) (xs : Core_dTerm.t_Value B_dData_dList.t_List) (ys : Core_dTerm.t_Value B_dData_dList.t_List) -> ((((((v_unifyIdxList ec) acc) depth) ((v_idxFuelFor xs) ys)) xs) ys))

# 306 "Vuna/Compiler/Elab/Case.vuna"
let v_branchIsReachable = (fun (mc0 : t_BranchVerdict) -> (match mc0 with
  | C_BranchVerdict_BranchOk -> true
  | _ -> false
))

# 348 "Vuna/Compiler/Elab/Case.vuna"
let rec v_firstColumnEnv = (fun (mc0 : int) (mc1 : Elab_dTypes.t_Ec) (mc2 : Elab_dTypes.t_Ctx) (mc3 : Core_dTerm.t_Value) -> (let dtnat__190 = mc0 in (if (dtnat__190 = 0) then B_dData_dMaybe.C_Maybe_Nothing else (let dtb__191 = (dtnat__190 - 1) in (match ((Elab_dTypes.v_forceVal mc1) mc3) with
  | Core_dTerm.C_Value_VPi (dtb__192, dtb__193, dtb__194, dtb__195, dtb__196) -> (if dtb__193 then (let ctx2 = (((Elab_dTypes.v_ctxBindValue dtb__192) dtb__195) mc2) in (let v = (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__192, (Elab_dTypes.v_ctxDepth mc2), B_dData_dList.C_List_Nil)))) in ((((v_firstColumnEnv dtb__191) mc1) ctx2) ((Core_dEval.v_applyClosure dtb__196) v)))) else (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = mc2; B_dData_dPair.f_Pair_second = dtb__195 })))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))

# 383 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_wildArgs = (fun (n : int) -> (if (n <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Frontend_dAst.C_Pat_PWild (Frontend_dAst.v_noNodeRef)), (v_wildArgs (n - 1))))))

# 387 "Vuna/Compiler/Elab/Case.vuna"
let rec v_ctorExplicitArity = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__197, dtb__198, dtb__199, dtb__200, dtb__201) -> (if dtb__198 then (v_ctorExplicitArity dtb__201) else (1 + (v_ctorExplicitArity dtb__201)))
  | _ -> 0
))

# 422 "Vuna/Compiler/Elab/Case.vuna"
let rec v_rigidIdxVals = (fun (mc0 : Core_dTerm.t_Value B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__202, dtb__203) -> (if (v_isRigidVal dtb__202) then (v_rigidIdxVals dtb__203) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 426 "Vuna/Compiler/Elab/Case.vuna"
and v_isRigidVal = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VBool (dtb__204) -> true
  | Core_dTerm.C_Value_VFloat (dtb__205) -> true
  | Core_dTerm.C_Value_VStr (dtb__206) -> true
  | Core_dTerm.C_Value_VInt (dtb__207) -> true
  | Core_dTerm.C_Value_VType (dtb__208) -> true
  | Core_dTerm.C_Value_VCon (dtb__209, dtb__210) -> (v_rigidIdxVals dtb__210)
  | _ -> false
))

# 454 "Vuna/Compiler/Elab/Case.vuna"
let rec v_bindCtorGo = (fun (cname : string) (fields : string B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Term) (subpats : Frontend_dAst.t_Pat B_dData_dList.t_List) (acc : Core_dTerm.t_Binder B_dData_dList.t_List) -> (match ty with
  | Core_dTerm.C_Term_TPi (dtb__211, dtb__212, dtb__213, dtb__214, dtb__215) -> (let domVal = ((Core_dEval.v_eval (Elab_dTypes.v_ctxEnv ctx)) dtb__214) in (if dtb__212 then (let famName = (dtb__211 ^ "#fam") in (let ctx2 = (((Elab_dTypes.v_ctxBindValue famName) domVal) ctx) in ((((((v_bindCtorGo cname) fields) ctx2) dtb__215) subpats) (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.v_binderOfPair { B_dData_dPair.f_Pair_first = famName; B_dData_dPair.f_Pair_second = Core_dTerm.C_Rig_Rig0 }), acc))))) else (match subpats with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_ErrC (((Base_dDiagnostics_dTc.v_tcMsg (Base_dDiagnostics_dTc.C_TcErr_CaseBranchTooFewArgs ("", ""))) (B_dData_dVec.C_Vec__x58__x58_ (cname, (B_dData_dVec.C_Vec__x58__x58_ (((B_dData_dString.v_join ", ") fields), B_dData_dVec.C_Vec_Nil)))))))
  | B_dData_dList.C_List__x58__x58_ (dtb__216, dtb__217) -> (match dtb__216 with
  | Frontend_dAst.C_Pat_PVar (dtb__218, dtb__219) -> ((((((((((v_bindCtorField cname) ((B_dData_dList.v_drop 1) fields)) ctx) dtb__213) domVal) dtb__215) dtb__218) ((Base_dSource.v_spanAtName dtb__218) (Frontend_dAst.v_nodeRefSpan dtb__219))) dtb__217) acc)
  | Frontend_dAst.C_Pat_PWild (dtb__220) -> ((((((((((v_bindCtorField cname) ((B_dData_dList.v_drop 1) fields)) ctx) dtb__213) domVal) dtb__215) "_") (Frontend_dAst.v_nodeRefSpan dtb__220)) dtb__217) acc)
  | Frontend_dAst.C_Pat_PAs (dtb__221, dtb__222, dtb__223) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__216)) Base_dDiagnostics_dTc.C_TcErr_NestedPatterns)
  | Frontend_dAst.C_Pat_PCon (dtb__224, dtb__225, dtb__226) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__216)) Base_dDiagnostics_dTc.C_TcErr_NestedPatterns)
  | Frontend_dAst.C_Pat_PInt (dtb__227, dtb__228) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__216)) Base_dDiagnostics_dTc.C_TcErr_NestedPatterns)
  | Frontend_dAst.C_Pat_PStr (dtb__229, dtb__230) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__216)) Base_dDiagnostics_dTc.C_TcErr_NestedPatterns)
  | Frontend_dAst.C_Pat_PRecord (dtb__231, dtb__232, dtb__233) -> ((Base_dDiagnostics_dTc.v_tcErr0 (Frontend_dAst.v_patSpan dtb__216)) Base_dDiagnostics_dTc.C_TcErr_NestedPatterns)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = ctx; B_dData_dPair.f_Pair_second = { B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse acc); B_dData_dPair.f_Pair_second = subpats } }))
))
# 486 "Vuna/Compiler/Elab/Case.vuna"
and v_bindCtorField = (fun (cname : string) (fields : string B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (rig : Core_dTerm.t_Rig) (domVal : Core_dTerm.t_Value) (cod : Core_dTerm.t_Term) (binderName : string) (binderSp : Base_dSource.t_Span) (rest : Frontend_dAst.t_Pat B_dData_dList.t_List) (acc : Core_dTerm.t_Binder B_dData_dList.t_List) -> (let ctx2 = (((Elab_dTypes.v_ctxBindValue binderName) domVal) ctx) in ((((((v_bindCtorGo cname) fields) ctx2) cod) rest) (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_Binder_binderName = binderName; Core_dTerm.f_Binder_binderRig = rig; Core_dTerm.f_Binder_binderSpan = binderSp }, acc)))))

# 451 "Vuna/Compiler/Elab/Case.vuna"
let v_bindCtorTele = (fun (cname : string) (fields : string B_dData_dList.t_List) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Term) (subpats : Frontend_dAst.t_Pat B_dData_dList.t_List) -> ((((((v_bindCtorGo cname) fields) ctx) ty) subpats) B_dData_dList.C_List_Nil))

# 481 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_ctorExplicitNames = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TPi (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> (if dtb__235 then (v_ctorExplicitNames dtb__238) else (B_dData_dList.C_List__x58__x58_ (dtb__234, (v_ctorExplicitNames dtb__238))))
  | _ -> B_dData_dList.C_List_Nil
))

# 493 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_freshTeleVals = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc1 : int) (mc2 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__239, dtb__240) -> (match dtb__239 with
  | { B_dData_dPair.f_Pair_first = dtb__241; B_dData_dPair.f_Pair_second = dtb__242 } -> (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__241, (mc1 + mc2), B_dData_dList.C_List_Nil)))), (((v_freshTeleVals dtb__240) mc1) (mc2 + 1))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 511 "Vuna/Compiler/Elab/Case.vuna"
let v_ctorResultTerms = (fun (c : Elab_dTypes.t_DtCtor) -> (match (Elab_dMeta.v_resultSpine (Elab_dTypes.v_dtCtorType c)) with
  | { B_dData_dPair.f_Pair_first = dtb__243; B_dData_dPair.f_Pair_second = dtb__244 } -> dtb__244
  | _ -> failwith "DT: impossible branch"
))

# 498 "Vuna/Compiler/Elab/Case.vuna"
let v_ctorResultVals = (fun (c : Elab_dTypes.t_DtCtor) (base : int) -> (let tele = (Elab_dTypes.v_dtCtorTelescope c) in (let env = (B_dData_dList.v_reverse (((v_freshTeleVals tele) base) 0)) in ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Core_dEval.v_eval env) t))) (v_ctorResultTerms c)))))

# 438 "Vuna/Compiler/Elab/Case.vuna"
let rec v_allCtorsUnsatisfiableGo = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__245, dtb__246) -> (match (((((v_unifyIdxListSized mc0) B_dData_dList.C_List_Nil) mc3) ((v_ctorResultVals dtb__245) mc3)) mc2) with
  | Base_dDiag.C_Check_OkC (dtb__247) -> false
  | Base_dDiag.C_Check_ErrC (dtb__248) -> ((((v_allCtorsUnsatisfiableGo mc0) dtb__246) mc2) mc3)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 435 "Vuna/Compiler/Elab/Case.vuna"
let v_allCtorsUnsatisfiable = (fun (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (depth : int) -> ((((v_allCtorsUnsatisfiableGo ec) (Elab_dTypes.v_dtDataCtors dd)) idxs) depth))

# 404 "Vuna/Compiler/Elab/Case.vuna"
let v_isEmptyFamilyValue = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (v : Core_dTerm.t_Value) -> (match ((Elab_dTypes.v_forceVal ec) v) with
  | Core_dTerm.C_Value_VNeutral (dtb__249) -> (match dtb__249 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__250, dtb__251) -> (if (B_dData_dBool.v_not (v_rigidIdxVals dtb__251)) then false else (match ((Elab_dMeta.v_dtDataLookup dtb__250) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> ((((v_allCtorsUnsatisfiable ec) dtb__252) dtb__251) depth)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))
  | _ -> false
)
  | _ -> false
))

# 396 "Vuna/Compiler/Elab/Case.vuna"
let rec v_ctxHasEmptyBinderAt = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : Elab_dTypes.t_Ctx) (mc2 : int) (mc3 : (string, Core_dTerm.t_Term) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (match dtb__253 with
  | { B_dData_dPair.f_Pair_first = dtb__255; B_dData_dPair.f_Pair_second = dtb__256 } -> (if (((v_isEmptyFamilyValue mc0) (Elab_dTypes.v_ctxDepth mc1)) (((Elab_dTypes.v_varTypeValue mc1) mc2) dtb__256)) then true else ((((v_ctxHasEmptyBinderAt mc0) mc1) (mc2 + 1)) dtb__254))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 393 "Vuna/Compiler/Elab/Case.vuna"
let v_ctxHasEmptyBinder = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) -> ((((v_ctxHasEmptyBinderAt ec) ctx) 0) (ctx).Elab_dTypes.f_Ctx_ctxItems))

# 311 "Vuna/Compiler/Elab/Case.vuna"
let v_branchAfterUnify = (fun (ec : Elab_dTypes.t_Ec) (branchCtx : Elab_dTypes.t_Ctx) (refs : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((v_ctxHasEmptyBinder ec) ((Elab_dTypes.v_ctxRefine branchCtx) refs)) then C_BranchVerdict_BranchImpossibleEmptyCtx else C_BranchVerdict_BranchOk))

# 508 "Vuna/Compiler/Elab/Case.vuna"
let v_ctorResultValsIn = (fun (ctx : Elab_dTypes.t_Ctx) (c : Elab_dTypes.t_DtCtor) -> ((B_dData_dList.v_map (fun (t : Core_dTerm.t_Term) -> ((Elab_dTypes.v_evalCtx ctx) t))) (v_ctorResultTerms c)))

# 318 "Vuna/Compiler/Elab/Case.vuna"
let v_branchVerdict = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) -> ((Base_dCommon.v_bind (((((v_bindCtorTele (Elab_dTypes.v_dtCtorName ctor)) (v_ctorExplicitNames (Elab_dTypes.v_dtCtorType ctor))) ctx) (Elab_dTypes.v_dtCtorType ctor)) (v_wildArgs (v_ctorExplicitArity (Elab_dTypes.v_dtCtorType ctor))))) (fun (p : (Elab_dTypes.t_Ctx, (Core_dTerm.t_Binder B_dData_dList.t_List, Frontend_dAst.t_Pat B_dData_dList.t_List) B_dData_dPair.t_Pair) B_dData_dPair.t_Pair) -> (let nd_uscrut5 = p in (match nd_uscrut5 with
  | { B_dData_dPair.f_Pair_first = dtb__257; B_dData_dPair.f_Pair_second = dtb__258 } -> (match dtb__258 with
  | { B_dData_dPair.f_Pair_first = dtb__259; B_dData_dPair.f_Pair_second = dtb__260 } -> (if (Elab_dMeta.v_nonEmpty dtb__260) then (Base_dDiag.v_icInternal "case coverage: constructor telescope arity mismatch") else (match (((((v_unifyIdxListSized ec) B_dData_dList.C_List_Nil) (Elab_dTypes.v_ctxDepth dtb__257)) ((v_ctorResultValsIn dtb__257) ctor)) ((B_dData_dList.v_map (fun (v : Core_dTerm.t_Value) -> (((Elab_dTypes.v_refineValue B_dData_dList.C_List_Nil) Core_dTerm.v_defaultFuel) v))) idxs)) with
  | Base_dDiag.C_Check_ErrC (dtb__261) -> (if ((dtb__261).Base_dDiag.f_Diagnostic_diagCode = (Base_dDiagnostics_dTc.v_tcCode Base_dDiagnostics_dTc.C_TcErr_IndexFuel)) then (Base_dDiag.C_Check_OkC (C_BranchVerdict_BranchOk)) else (Base_dDiag.C_Check_OkC (C_BranchVerdict_BranchImpossibleIndex)))
  | Base_dDiag.C_Check_OkC (dtb__262) -> (Base_dDiag.C_Check_OkC ((((v_branchAfterUnify ec) dtb__257) dtb__262)))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))

# 334 "Vuna/Compiler/Elab/Case.vuna"
let v_branchReachable = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (ctor : Elab_dTypes.t_DtCtor) -> ((Base_dCommon.v_bind ((((v_branchVerdict ctx) ec) idxs) ctor)) (fun (v : t_BranchVerdict) -> (Base_dDiag.C_Check_OkC ((v_branchIsReachable v))))))

# 376 "Vuna/Compiler/Elab/Case.vuna"
let rec v_firstColumnCoverGo = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) (mc4 : (string, int) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc5 : string B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__263, dtb__264) -> ((Base_dCommon.v_bind ((((v_branchReachable mc0) mc1) mc2) dtb__263)) (fun (ok : bool) -> ((((((v_firstColumnCoverGo mc0) mc1) mc2) dtb__264) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Elab_dTypes.v_dtCtorName dtb__263); B_dData_dPair.f_Pair_second = (v_ctorExplicitArity (Elab_dTypes.v_dtCtorType dtb__263)) }, mc4))) (if ok then (B_dData_dList.C_List__x58__x58_ ((Elab_dTypes.v_dtCtorName dtb__263), mc5)) else mc5))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dPair.f_Pair_first = (B_dData_dList.v_reverse mc4); B_dData_dPair.f_Pair_second = (B_dData_dList.v_reverse mc5) }))))
  | _ -> failwith "DT: impossible branch"
))

# 364 "Vuna/Compiler/Elab/Case.vuna"
let v_firstColumnCover = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (ty : Core_dTerm.t_Value) -> (let nd_uscrut3 = ((((v_firstColumnEnv (bi_natFromInt 512)) ec) ctx) ty) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__265) -> (match dtb__265 with
  | { B_dData_dPair.f_Pair_first = dtb__266; B_dData_dPair.f_Pair_second = dtb__267 } -> (let nd_uscrut10 = ((Elab_dTypes.v_forceVal ec) dtb__267) in (match nd_uscrut10 with
  | Core_dTerm.C_Value_VNeutral (dtb__268) -> (match dtb__268 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__269, dtb__270) -> (match ((Elab_dMeta.v_dtDataLookup dtb__269) (Elab_dTypes.v_ecDatas ec)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Just (dtb__271) -> ((((((v_firstColumnCoverGo dtb__266) ec) dtb__270) (Elab_dTypes.v_dtDataCtors dtb__271)) B_dData_dList.C_List_Nil) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
)
  | _ -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | _ -> failwith "DT: impossible branch"
)))

# 525 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_teleValsFrom = (fun (low : int) (k : int) -> (if (k <= 0) then B_dData_dList.C_List_Nil else (B_dData_dList.C_List__x58__x58_ ((Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar ("_tele", low, B_dData_dList.C_List_Nil)))), ((v_teleValsFrom (low + 1)) (k - 1))))))

# 519 "Vuna/Compiler/Elab/Case.vuna"
let v_ctorValueIn = (fun (ctx : Elab_dTypes.t_Ctx) (c : Elab_dTypes.t_DtCtor) -> (Core_dTerm.C_Value_VCon ((Elab_dTypes.v_dtCtorName c), ((v_teleValsFrom ((Elab_dTypes.v_ctxDepth ctx) - (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope c)))) (B_dData_dList.v_length (Elab_dTypes.v_dtCtorTelescope c))))))

# 537 "Vuna/Compiler/Elab/Case.vuna"
let v_reflectScrutinee = (fun (ec : Elab_dTypes.t_Ec) (depth : int) (refs : (int, Core_dTerm.t_Value) B_dData_dPair.t_Pair B_dData_dList.t_List) (ctorVal : Core_dTerm.t_Value) (scrutVal : Core_dTerm.t_Value) -> (match ((((Core_dEval.v_force (Elab_dTypes.v_ecDefTbl ec)) (Elab_dTypes.v_ecSolsP ec)) Core_dTerm.v_defaultFuel) (((Elab_dTypes.v_refineValue refs) Core_dTerm.v_defaultFuel) scrutVal)) with
  | Core_dTerm.C_Value_VNeutral (dtb__272) -> (let nd_uscrut6 = dtb__272 in (match nd_uscrut6 with
  | Core_dTerm.C_Neutral_NVar (dtb__273, dtb__274, dtb__275) -> (match dtb__275 with
  | B_dData_dList.C_List_Nil -> ((((((v_unifyIdx ec) refs) depth) Core_dTerm.v_defaultFuel) (Core_dTerm.C_Value_VNeutral (dtb__272))) ctorVal)
  | _ -> (Base_dDiag.C_Check_OkC (refs))
)
  | _ -> (Base_dDiag.C_Check_OkC (refs))
))
  | _ -> (Base_dDiag.C_Check_OkC (refs))
))

# 556 "Vuna/Compiler/Elab/Case.vuna"
let v_patIrrefutable = (fun (p : Frontend_dAst.t_Pat) -> (Elab_dCoverage.v_patIsBinder p))

# 559 "Vuna/Compiler/Elab/Case.vuna"
let rec v_patsAllIrrefutable = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__276, dtb__277) -> (if (v_patIrrefutable dtb__276) then (v_patsAllIrrefutable dtb__277) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 563 "Vuna/Compiler/Elab/Case.vuna"
let rec v_ctorHeadCovered = (fun (mc0 : string) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__278, dtb__279) -> (match dtb__278 with
  | { B_dData_dPair.f_Pair_first = dtb__280; B_dData_dPair.f_Pair_second = dtb__281 } -> (match dtb__280 with
  | Frontend_dAst.C_Pat_PCon (dtb__282, dtb__283, dtb__284) -> (if (if (dtb__282 = mc0) then (v_patsAllIrrefutable dtb__283) else false) then true else ((v_ctorHeadCovered mc0) dtb__279))
  | _ -> ((v_ctorHeadCovered mc0) dtb__279)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 574 "Vuna/Compiler/Elab/Case.vuna"
let v_litPatEq = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__285, dtb__286) -> (match mc1 with
  | Frontend_dAst.C_Pat_PStr (dtb__287, dtb__288) -> (dtb__285 = dtb__287)
  | _ -> false
)
  | Frontend_dAst.C_Pat_PInt (dtb__289, dtb__290) -> (match mc1 with
  | Frontend_dAst.C_Pat_PInt (dtb__291, dtb__292) -> (dtb__289 = dtb__291)
  | _ -> false
)
  | _ -> false
))

# 570 "Vuna/Compiler/Elab/Case.vuna"
let rec v_litHeadCovered = (fun (mc0 : Frontend_dAst.t_Pat) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__293, dtb__294) -> (match dtb__293 with
  | { B_dData_dPair.f_Pair_first = dtb__295; B_dData_dPair.f_Pair_second = dtb__296 } -> (if ((v_litPatEq mc0) dtb__295) then true else ((v_litHeadCovered mc0) dtb__294))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 585 "Vuna/Compiler/Elab/Case.vuna"
let v_litLabel = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PStr (dtb__297, dtb__298) -> (String.concat "" ["\""; dtb__297; "\""])
  | Frontend_dAst.C_Pat_PInt (dtb__299, dtb__300) -> (string_of_int dtb__299)
  | _ -> ""
))

# 594 "Vuna/Compiler/Elab/Case.vuna"
let rec v_stripAsPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PAs (dtb__301, dtb__302, dtb__303) -> (v_stripAsPat dtb__302)
  | _ -> mc0
))

# 599 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_stripAsPats = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__304, dtb__305) -> (match dtb__304 with
  | { B_dData_dPair.f_Pair_first = dtb__306; B_dData_dPair.f_Pair_second = dtb__307 } -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (v_stripAsPat dtb__306); B_dData_dPair.f_Pair_second = dtb__307 }, (v_stripAsPats dtb__305)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 652 "Vuna/Compiler/Elab/Case.vuna"
let rec v_hasLitHead = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__308, dtb__309) -> (match dtb__308 with
  | { B_dData_dPair.f_Pair_first = dtb__310; B_dData_dPair.f_Pair_second = dtb__311 } -> (match dtb__310 with
  | Frontend_dAst.C_Pat_PInt (dtb__312, dtb__313) -> true
  | Frontend_dAst.C_Pat_PStr (dtb__314, dtb__315) -> true
  | Frontend_dAst.C_Pat_PVar (dtb__316, dtb__317) -> (v_hasLitHead dtb__309)
  | Frontend_dAst.C_Pat_PAs (dtb__318, dtb__319, dtb__320) -> (v_hasLitHead dtb__309)
  | Frontend_dAst.C_Pat_PWild (dtb__321) -> (v_hasLitHead dtb__309)
  | Frontend_dAst.C_Pat_PCon (dtb__322, dtb__323, dtb__324) -> (v_hasLitHead dtb__309)
  | Frontend_dAst.C_Pat_PRecord (dtb__325, dtb__326, dtb__327) -> (v_hasLitHead dtb__309)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 667 "Vuna/Compiler/Elab/Case.vuna"
let[@tail_mod_cons] rec v_altNames = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__328, dtb__329) -> (match dtb__328 with
  | { B_dData_dPair.f_Pair_first = dtb__330; B_dData_dPair.f_Pair_second = dtb__331 } -> (match dtb__330 with
  | Frontend_dAst.C_Pat_PCon (dtb__332, dtb__333, dtb__334) -> (B_dData_dList.C_List__x58__x58_ (dtb__332, (v_altNames dtb__329)))
  | _ -> (v_altNames dtb__329)
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 674 "Vuna/Compiler/Elab/Case.vuna"
let rec v_hasCatchAll = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__335, dtb__336) -> (match dtb__335 with
  | { B_dData_dPair.f_Pair_first = dtb__337; B_dData_dPair.f_Pair_second = dtb__338 } -> (match dtb__337 with
  | Frontend_dAst.C_Pat_PVar (dtb__339, dtb__340) -> true
  | Frontend_dAst.C_Pat_PWild (dtb__341) -> true
  | Frontend_dAst.C_Pat_PAs (dtb__342, dtb__343, dtb__344) -> (v_hasCatchAll dtb__336)
  | Frontend_dAst.C_Pat_PCon (dtb__345, dtb__346, dtb__347) -> (v_hasCatchAll dtb__336)
  | Frontend_dAst.C_Pat_PInt (dtb__348, dtb__349) -> (v_hasCatchAll dtb__336)
  | Frontend_dAst.C_Pat_PStr (dtb__350, dtb__351) -> (v_hasCatchAll dtb__336)
  | Frontend_dAst.C_Pat_PRecord (dtb__352, dtb__353, dtb__354) -> (v_hasCatchAll dtb__336)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 699 "Vuna/Compiler/Elab/Case.vuna"
let rec v_anyNestedArg = (fun (mc0 : Frontend_dAst.t_Pat B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__355, dtb__356) -> (match dtb__355 with
  | Frontend_dAst.C_Pat_PVar (dtb__357, dtb__358) -> (v_anyNestedArg dtb__356)
  | Frontend_dAst.C_Pat_PWild (dtb__359) -> (v_anyNestedArg dtb__356)
  | Frontend_dAst.C_Pat_PAs (dtb__360, dtb__361, dtb__362) -> true
  | Frontend_dAst.C_Pat_PCon (dtb__363, dtb__364, dtb__365) -> true
  | Frontend_dAst.C_Pat_PInt (dtb__366, dtb__367) -> true
  | Frontend_dAst.C_Pat_PStr (dtb__368, dtb__369) -> true
  | Frontend_dAst.C_Pat_PRecord (dtb__370, dtb__371, dtb__372) -> true
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Compiler/Elab/Case.vuna"
let v_nestedInPat = (fun (mc0 : Frontend_dAst.t_Pat) -> (match mc0 with
  | Frontend_dAst.C_Pat_PCon (dtb__373, dtb__374, dtb__375) -> (v_anyNestedArg dtb__374)
  | _ -> false
))

# 691 "Vuna/Compiler/Elab/Case.vuna"
let rec v_anyNestedPat = (fun (mc0 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__376, dtb__377) -> (match dtb__376 with
  | { B_dData_dPair.f_Pair_first = dtb__378; B_dData_dPair.f_Pair_second = dtb__379 } -> (if (v_nestedInPat dtb__378) then true else (v_anyNestedPat dtb__377))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 733 "Vuna/Compiler/Elab/Case.vuna"
let rec v_missingCtors = (fun (mc0 : Elab_dTypes.t_Ctx) (mc1 : Elab_dTypes.t_Ec) (mc2 : Core_dTerm.t_Value B_dData_dList.t_List) (mc3 : string B_dData_dList.t_List) (mc4 : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__380, dtb__381) -> (if ((B_dData_dList.v_memName (Elab_dTypes.v_dtCtorName dtb__380)) mc3) then (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__381) else ((Base_dCommon.v_bind ((((v_branchReachable mc0) mc1) mc2) dtb__380)) (fun (reachable : bool) -> (if reachable then ((Base_dCommon.v_bind (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__381)) (fun (tail : (string, Base_dSource.t_Span B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = (Frontend_dAst.v_ctorDisplayName (Elab_dTypes.v_dtCtorName dtb__380)); B_dData_dPair.f_Pair_second = (dtb__380).Elab_dTypes.f_DtCtor_dtCtorSpan }, tail)))))) else (((((v_missingCtors mc0) mc1) mc2) mc3) dtb__381)))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 727 "Vuna/Compiler/Elab/Case.vuna"
let v_checkCovered = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (_udd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (written : string B_dData_dList.t_List) (_ualts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) (ctors : Elab_dTypes.t_DtCtor B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((v_missingCtors ctx) ec) idxs) written) ctors)) (fun (missing : (string, Base_dSource.t_Span B_dData_dMaybe.t_Maybe) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (if ((B_dData_dList.v_length missing) = 0) then (Base_dDiag.C_Check_OkC (Elab_dCoverage.C_CoverVerdict_CoverProved)) else ((Base_dDiagnostics_dTc.v_tcCoverageMissing sp) missing)))))

# 723 "Vuna/Compiler/Elab/Case.vuna"
let v_checkCoverage = (fun (ctx : Elab_dTypes.t_Ctx) (ec : Elab_dTypes.t_Ec) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (sp : Base_dSource.t_Span) -> ((((((((v_checkCovered ctx) ec) dd) idxs) (v_altNames alts)) alts) sp) (Elab_dTypes.v_dtDataCtors dd)))

# 743 "Vuna/Compiler/Elab/Case.vuna"
let v_checkCaseDone = (fun (ec : Elab_dTypes.t_Ec) (ctx : Elab_dTypes.t_Ctx) (dd : Elab_dTypes.t_DtData) (idxs : Core_dTerm.t_Value B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (_uexpected : Core_dTerm.t_Value) (sp : Base_dSource.t_Span) (scrutTerm : Core_dTerm.t_Term) (altTerms : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (if (v_hasCatchAll alts) then (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dPair.f_Pair_second = ec })) else ((Base_dCommon.v_bind ((((((v_checkCoverage ctx) ec) dd) idxs) alts) sp)) (fun (_u : Elab_dCoverage.t_CoverVerdict) -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = (Core_dTerm.C_Term_TCase (scrutTerm, altTerms)); B_dData_dPair.f_Pair_second = ec }))))))

# 754 "Vuna/Compiler/Elab/Case.vuna"
let v_branchRemovalSpan = (fun (patSpan : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) -> { Base_dSource.f_Span_spanFile = (Base_dSource.v_spanFile patSpan); Base_dSource.f_Span_spanStartLine = (Base_dSource.v_spanStartLine patSpan); Base_dSource.f_Span_spanStartCol = 1; Base_dSource.f_Span_spanEndLine = ((Base_dSource.v_spanEndLine (Frontend_dAst.v_exprSpan body)) + 1); Base_dSource.f_Span_spanEndCol = 1; Base_dSource.f_Span_spanStartOffset = ((Base_dSource.v_spanStartOffset patSpan) - ((Base_dSource.v_spanStartCol patSpan) - 1)); Base_dSource.f_Span_spanEndOffset = (Base_dSource.v_spanEndOffset (Frontend_dAst.v_exprSpan body)) })

# 766 "Vuna/Compiler/Elab/Case.vuna"
let v_removeBranchSuggest = (fun (title : string) (patSpan : Base_dSource.t_Span) (body : Frontend_dAst.t_Expr) (d : Base_dDiag.t_Diagnostic) -> ((Base_dDiag.v_withSuggestion { Base_dDiag.f_Suggestion_suggestionTitle = title; Base_dDiag.f_Suggestion_suggestionApplicability = Base_dDiag.C_Applicability_MachineApplicable; Base_dDiag.f_Suggestion_suggestionEdits = (B_dData_dList.C_List__x58__x58_ ({ Base_dDiag.f_DiagEdit_editSpan = ((v_branchRemovalSpan patSpan) body); Base_dDiag.f_DiagEdit_editNewText = "" }, B_dData_dList.C_List_Nil)) }) d))

# 642 "Vuna/Compiler/Elab/Case.vuna"
let v_checkCatchAll = (fun (mc0 : Elab_dTypes.t_Ec) (mc1 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc2 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair) (mc3 : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (mc4 : Base_dSource.t_Span) -> (match mc3 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = mc0 }))
  | _ -> (if (v_hasLitHead mc3) then (let ec1 = ((((Elab_dUsage.v_warnAt0Mod mc0) (((v_removeBranchSuggest "remove unreachable branch") mc4) (B_dData_dPair.v_secondOf mc2))) mc4) Base_dDiagnostics_dWarning.C_WarnErr_WarnBranchAfterCatchAll) in (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = ec1 }))) else ((Base_dDiagnostics_dTc.v_tcErr0 mc4) Base_dDiagnostics_dTc.C_TcErr_CatchAllNotLast))
))

# 607 "Vuna/Compiler/Elab/Case.vuna"
let rec v_checkCaseAltsGo = (fun (ec : Elab_dTypes.t_Ec) (prevs : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (let nd_uscrut3 = alts in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (match dtb__382 with
  | { B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 } -> (match dtb__384 with
  | Frontend_dAst.C_Pat_PCon (dtb__386, dtb__387, dtb__388) -> (if ((v_ctorHeadCovered dtb__386) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant constructor branch") (Frontend_dAst.v_nodeRefSpan dtb__388)) dtb__385)) (Frontend_dAst.v_nodeRefSpan dtb__388)) (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantCtorBranch (dtb__386))) dtb__386) in (((v_checkCaseAltsGo ec1) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383)) else (((v_checkCaseAltsGo ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383))
  | Frontend_dAst.C_Pat_PInt (dtb__389, dtb__390) -> (if ((v_litHeadCovered dtb__384) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant literal branch") (Frontend_dAst.v_nodeRefSpan dtb__390)) dtb__385)) (Frontend_dAst.v_nodeRefSpan dtb__390)) (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantLiteralBranch ((v_litLabel dtb__384)))) (v_litLabel dtb__384)) in (((v_checkCaseAltsGo ec1) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383)) else (((v_checkCaseAltsGo ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383))
  | Frontend_dAst.C_Pat_PStr (dtb__391, dtb__392) -> (if ((v_litHeadCovered dtb__384) prevs) then (let ec1 = (((((Elab_dUsage.v_warnAt1Mod ec) (((v_removeBranchSuggest "remove redundant literal branch") (Frontend_dAst.v_nodeRefSpan dtb__392)) dtb__385)) (Frontend_dAst.v_nodeRefSpan dtb__392)) (Base_dDiagnostics_dWarning.C_WarnErr_WarnRedundantLiteralBranch ((v_litLabel dtb__384)))) (v_litLabel dtb__384)) in (((v_checkCaseAltsGo ec1) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383)) else (((v_checkCaseAltsGo ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383))
  | Frontend_dAst.C_Pat_PAs (dtb__393, dtb__394, dtb__395) -> (((v_checkCaseAltsGo ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383)
  | Frontend_dAst.C_Pat_PVar (dtb__396, dtb__397) -> (((((v_checkCatchAll ec) prevs) { B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }) dtb__383) (Frontend_dAst.v_nodeRefSpan dtb__397))
  | Frontend_dAst.C_Pat_PWild (dtb__398) -> (((((v_checkCatchAll ec) prevs) { B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }) dtb__383) (Frontend_dAst.v_nodeRefSpan dtb__398))
  | Frontend_dAst.C_Pat_PRecord (dtb__399, dtb__400, dtb__401) -> (((v_checkCaseAltsGo ec) (B_dData_dList.C_List__x58__x58_ ({ B_dData_dPair.f_Pair_first = dtb__384; B_dData_dPair.f_Pair_second = dtb__385 }, prevs))) dtb__383)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dPair.f_Pair_first = 0; B_dData_dPair.f_Pair_second = ec }))
  | _ -> failwith "DT: impossible branch"
)))

# 604 "Vuna/Compiler/Elab/Case.vuna"
let v_checkCaseAltsFlat = (fun (ec : Elab_dTypes.t_Ec) (alts : (Frontend_dAst.t_Pat, Frontend_dAst.t_Expr) B_dData_dPair.t_Pair B_dData_dList.t_List) -> (((v_checkCaseAltsGo ec) B_dData_dList.C_List_Nil) (v_stripAsPats alts)))

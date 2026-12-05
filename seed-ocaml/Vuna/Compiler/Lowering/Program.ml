open Vuna_runtime
type t_LwSt = { f_LwSt_lwNext : int; f_LwSt_lwBinder : int }
and t_LamParam = { f_LamParam_lamParamName : string; f_LamParam_lamParamRig : Core_dTerm.t_Rig; f_LamParam_lamParamTy : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe }
and t_LamChainIn = { f_LamChainIn_lamChainBinders : t_LamParam B_dData_dList.t_List; f_LamChainIn_lamChainBody : Core_dTerm.t_Term; f_LamChainIn_lamChainResultTy : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe }
and t_AltEnvIn = { f_AltEnvIn_aeEnv : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List; f_AltEnvIn_aePats : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List; f_AltEnvIn_aeSt : t_LwSt }

# 57 "Vuna/Compiler/Lowering/Program.vuna"
let v_binderErasedOf = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased)

# 74 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerBudgetFor = (fun (size : int) -> (512 + (8 * size)))

# 151 "Vuna/Compiler/Lowering/Program.vuna"
let v_justTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__0) -> (B_dData_dMaybe.C_Maybe_Just (dtb__0))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque))
  | _ -> failwith "DT: impossible branch"
))

# 155 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_binderAtIn = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__1, dtb__2) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__1)) else ((v_binderAtIn (mc0 - 1)) dtb__2))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 160 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_runtimeBinderAt = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__3, dtb__4) -> (if (v_binderErasedOf dtb__3) then ((v_runtimeBinderAt mc0) dtb__4) else (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__3)) else ((v_runtimeBinderAt (mc0 - 1)) dtb__4)))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 171 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_runtimePairGo = (fun (mc0 : int) (mc1 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__5, dtb__6) -> (let erased = (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf dtb__5)) in (if (mc2 <= 0) then (if erased then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (mc0))) else (((v_runtimePairGo (if erased then mc0 else (mc0 + 1))) dtb__6) (mc2 - 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 168 "Vuna/Compiler/Lowering/Program.vuna"
let v_runtimeIndexInPairs = (fun (i : int) (ctx : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_runtimePairGo 0) ctx) i))

# 181 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_recordFieldNameAt = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (if (dtb__9 = mc0) then (Base_dDiag.C_Check_OkC (dtb__10)) else ((v_recordFieldNameAt mc0) dtb__8))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "record field position out of range")
  | _ -> failwith "DT: impossible branch"
))

# 186 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_recordTermAsAppIn = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__11, dtb__12) -> (match dtb__11 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__13; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__14 } -> ((v_recordTermAsAppIn (Core_dTerm.C_Term_TApp (mc0, dtb__13, dtb__14, Base_dSource.v_spanEmpty))) dtb__12)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 192 "Vuna/Compiler/Lowering/Program.vuna"
let v_finOfNatSuccIr = (let kb = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (-1001); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("k")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (let ib = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (-1002); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("i")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (kb, (B_dData_dList.C_List__x58__x58_ (ib, B_dData_dList.C_List_Nil)))), (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)), (Vuna_dIr_dModel.C_Ir_IrIf ((Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtGtInt)), (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (ib)), (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (kb)), B_dData_dList.C_List_Nil)))))), (Vuna_dIr_dModel.C_Ir_IrVar (kb)), (Vuna_dIr_dModel.C_Ir_IrVar (ib))))))))

# 251 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerBridgeGuard = (fun (env : Lowering_dEnv.t_LwEnv) (sym : Vuna_dIr_dSym.t_IrRtSym) (ir : Vuna_dIr_dModel.t_Ir) -> (if (Vuna_dIr_dRuntime.v_irRtBridgesList sym) then (if (env).Lowering_dEnv.f_LwEnv_lwHasListFamily then (Base_dDiag.C_Check_OkC (ir)) else ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_ListBridgeRequired ((Vuna_dIr_dSym.v_irRtSymText sym)))) (Vuna_dIr_dSym.v_irRtSymText sym))) else (Base_dDiag.C_Check_OkC (ir))))

# 261 "Vuna/Compiler/Lowering/Program.vuna"
let v_effUnitTyIn = (Vuna_dIr_dModel.C_IrTy_IrTyData (Base_dIntrinsics.v_effUnitTypeName, B_dData_dList.C_List_Nil))

# 236 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerIntrinsicRef = (fun (env : Lowering_dEnv.t_LwEnv) (i : Base_dIntrinsics.t_Intrinsic) -> (let sym = (Vuna_dIr_dSym.C_IrRtSym_RtC ((Base_dIntrinsics.v_intrinsicSym i))) in (if (Base_dIntrinsics.v_intrinsicReturnsEff i) then (((v_lowerBridgeGuard env) sym) (Vuna_dIr_dModel.C_Ir_IrEffThunk (Base_dIntrinsics.v_effTypeName, Base_dIntrinsics.v_effMkCtor, v_effUnitTyIn, (Base_dIntrinsics.v_intrinsicArity i), (Vuna_dIr_dModel.C_Ir_IrRt (sym))))) else (((v_lowerBridgeGuard env) sym) (Vuna_dIr_dModel.C_Ir_IrRt (sym))))))

# 205 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerGlobalRef = (fun (env : Lowering_dEnv.t_LwEnv) (name : string) -> (if (name = Base_dIntrinsics.v_natZeroCtor) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrInt (0)))) else (if (name = Base_dIntrinsics.v_finZeroCtor) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrInt (0)))) else (if (name = "strFromFloat") then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrGlobal (Lowering_dEnv.v_floatRenderRefName)))) else (if (name = Base_dIntrinsics.v_natSuccCtor) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntime.v_irRtNatSucc)))) else (if (name = Base_dIntrinsics.v_finSuccCtor) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntime.v_irRtNatSucc)))) else (if (name = Base_dIntrinsics.v_finToNatName) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt)))))) else (if (name = Base_dIntrinsics.v_finOfNatSuccName) then (Base_dDiag.C_Check_OkC (v_finOfNatSuccIr)) else (if (if (name = Base_dIntrinsics.v_vecGetName) then ((env).Lowering_dEnv.f_LwEnv_lwShared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat else false) then (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecGet)))))) else (let nd_uscrut2 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (env).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Base_dIntrinsics.v_findIntrinsic name) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> ((v_lowerIntrinsicRef env) dtb__15)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrGlobal (name))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__16) -> (match dtb__16 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__17; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__18 } -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrCtor (dtb__17, name, B_dData_dMaybe.C_Maybe_Nothing, B_dData_dList.C_List_Nil))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))))))))

# 277 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_collectLamChainIn = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__19, dtb__20, dtb__21, dtb__22, dtb__23) -> (let p = (v_collectLamChainIn dtb__23) in (let result = (match (p).f_LamChainIn_lamChainResultTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (p).f_LamChainIn_lamChainResultTy
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core_dTerm.v_lamResultTyOf dtb__21)
  | _ -> failwith "DT: impossible branch"
) in { f_LamChainIn_lamChainBinders = (B_dData_dList.C_List__x58__x58_ ({ f_LamParam_lamParamName = dtb__19; f_LamParam_lamParamRig = dtb__20; f_LamParam_lamParamTy = (Core_dTerm.v_lamBinderTyOf dtb__21) }, (p).f_LamChainIn_lamChainBinders)); f_LamChainIn_lamChainBody = (p).f_LamChainIn_lamChainBody; f_LamChainIn_lamChainResultTy = result }))
  | _ -> { f_LamChainIn_lamChainBinders = B_dData_dList.C_List_Nil; f_LamChainIn_lamChainBody = mc0; f_LamChainIn_lamChainResultTy = B_dData_dMaybe.C_Maybe_Nothing }
))

# 355 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_countRuntimeParams = (fun (mc0 : t_LamParam B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__25, dtb__26) -> (if (Core_dTerm.v_rigIsErased (dtb__25).f_LamParam_lamParamRig) then (v_countRuntimeParams dtb__26) else (1 + (v_countRuntimeParams dtb__26)))
  | B_dData_dList.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 360 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_sigArrowTys = (fun (fuel : int) (ty : Vuna_dIr_dModel.t_IrTy) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match ty with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__27, dtb__28) -> (match ((v_sigArrowTys (fuel - 1)) dtb__28) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__29) -> (B_dData_dMaybe.C_Maybe_Just ((B_dData_dList.C_List__x58__x58_ (dtb__27, dtb__29))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (B_dData_dMaybe.C_Maybe_Just (B_dData_dList.C_List_Nil))
)))

# 379 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_headGlobalOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TRecord (dtb__30, dtb__31) -> (B_dData_dMaybe.C_Maybe_Just (dtb__30))
  | Core_dTerm.C_Term_TApp (dtb__32, dtb__33, dtb__34, dtb__35) -> (v_headGlobalOf dtb__32)
  | Core_dTerm.C_Term_TGlobal (dtb__36) -> (B_dData_dMaybe.C_Maybe_Just (dtb__36))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 373 "Vuna/Compiler/Lowering/Program.vuna"
let v_effResultTyOf = (fun (t : Core_dTerm.t_Term) -> (match (v_headGlobalOf t) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__37) -> (if (dtb__37 = Vuna_dIr_dModel.v_irEffTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, (B_dData_dList.C_List__x58__x58_ (Vuna_dIr_dModel.C_IrTy_IrTyOpaque, B_dData_dList.C_List_Nil)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 386 "Vuna/Compiler/Lowering/Program.vuna"
let v_binderOfParam = (fun (env : Lowering_dEnv.t_LwEnv) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (id : int) (p : t_LamParam) -> (if (Core_dTerm.v_rigIsErased (p).f_LamParam_lamParamRig) then Vuna_dIr_dModel.v_mkIrBinderErased else (match (p).f_LamParam_lamParamTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dModel.v_mkIrBinderOpaque id) (p).f_LamParam_lamParamName)
  | B_dData_dMaybe.C_Maybe_Just (dtb__38) -> (((Vuna_dIr_dModel.v_mkIrBinderTyped id) (p).f_LamParam_lamParamName) (((Lowering_dTy.v_annotTyOfTotal env) outer) dtb__38))
  | _ -> failwith "DT: impossible branch"
)))

# 398 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_bindersOfParamsHint = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (mc3 : int) (mc4 : t_LamParam B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__39, dtb__40) -> (let erased = (Core_dTerm.v_rigIsErased (dtb__39).f_LamParam_lamParamRig) in (let hint = (if erased then B_dData_dMaybe.C_Maybe_Nothing else (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__44, dtb__45) -> (B_dData_dMaybe.C_Maybe_Just (dtb__44))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)) in (let restHints = (if erased then mc2 else (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__42, dtb__43) -> dtb__43
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)) in (let b = (match hint with
  | B_dData_dMaybe.C_Maybe_Just (dtb__41) -> (((Vuna_dIr_dModel.v_mkIrBinderTyped mc3) (dtb__39).f_LamParam_lamParamName) dtb__41)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_binderOfParam mc0) mc1) mc3) dtb__39)
  | _ -> failwith "DT: impossible branch"
) in (let tail = (((((v_bindersOfParamsHint mc0) (B_dData_dList.C_List__x58__x58_ (b, mc1))) restHints) (mc3 + 1)) dtb__40) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (b, (B_dData_dTuple_dOps.v_firstOf tail))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf tail) })))))
  | B_dData_dList.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))

# 431 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_peelLams = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__46, dtb__47, dtb__48, dtb__49, dtb__50) -> (v_peelLams dtb__50)
  | _ -> mc0
))

# 435 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_stripEraseHead = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__51, dtb__52, dtb__53, dtb__54) -> (match dtb__51 with
  | Core_dTerm.C_Term_TGlobal (dtb__55) -> (if (dtb__55 = Base_dIntrinsics.v_primEraseName) then (v_stripEraseHead dtb__52) else (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TGlobal (dtb__55)), dtb__52, Core_dTerm.C_Rig_Rig1, dtb__54)))
  | _ -> mc0
)
  | _ -> mc0
))

# 440 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_conHeadOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__56, dtb__57, dtb__58, dtb__59) -> (v_conHeadOf dtb__56)
  | Core_dTerm.C_Term_TCon (dtb__60, dtb__61) -> (B_dData_dMaybe.C_Maybe_Just (dtb__60))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 445 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_appHeadVarIdx = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__62, dtb__63, dtb__64, dtb__65) -> (match dtb__62 with
  | Core_dTerm.C_Term_TGlobal (dtb__66) -> (if (dtb__66 = Base_dIntrinsics.v_primEraseName) then (v_appHeadVarIdx dtb__63) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> (v_appHeadVarIdx dtb__62)
)
  | Core_dTerm.C_Term_TVar (dtb__67, dtb__68, dtb__69) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__67; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__68 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 454 "Vuna/Compiler/Lowering/Program.vuna"
let v_projFieldOf = (fun (mc0 : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__70) -> (let nd_uscrut3 = (v_peelLams dtb__70) in (match nd_uscrut3 with
  | Core_dTerm.C_Term_TCase (dtb__71, dtb__72) -> (match dtb__72 with
  | B_dData_dList.C_List__x58__x58_ (dtb__73, dtb__74) -> (match dtb__74 with
  | B_dData_dList.C_List_Nil -> (let nd_uscrut10 = (v_appHeadVarIdx (Core_dTerm.v_caseAltBody dtb__73)) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__75) -> (match dtb__75 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__76; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__77 } -> (let n = (B_dData_dList.v_length (dtb__73).Core_dTerm.f_CaseAlt_caseAltBinders) in (let k = ((bi_natSub n 1) - dtb__77) in (if (if (dtb__77 >= 0) then (dtb__77 < n) else false) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__73).Core_dTerm.f_CaseAlt_caseAltName; B_dData_dTuple.f_Tuple2_t2_u1 = k })) else B_dData_dMaybe.C_Maybe_Nothing)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 468 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_nthTerm = (fun (k : int) (xs : Core_dTerm.t_Term B_dData_dList.t_List) -> (if (k < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__78, dtb__79) -> (if (k = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__78)) else ((v_nthTerm (k - 1)) dtb__79))
  | _ -> failwith "DT: impossible branch"
)))

# 477 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_foldAppTerm = (fun (mc0 : Core_dTerm.t_Term) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__80, dtb__81) -> ((v_foldAppTerm (Core_dTerm.C_Term_TApp (mc0, (B_dData_dTuple_dOps.v_firstOf dtb__80), (B_dData_dTuple_dOps.v_secondOf dtb__80), Base_dSource.v_spanEmpty))) dtb__81)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 481 "Vuna/Compiler/Lowering/Program.vuna"
let v_isEffBuilder = (fun (field : Core_dTerm.t_Term) -> (match (v_conHeadOf (v_peelLams (v_stripEraseHead field))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__82) -> (dtb__82 = Vuna_dIr_dModel.v_irEffMkCtor)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 487 "Vuna/Compiler/Lowering/Program.vuna"
let v_dictFieldOf = (fun (env : Lowering_dEnv.t_LwEnv) (defName : string) (ctor : string) (k : int) -> (match ((Lowering_dEnv.v_lwDefBodyOf defName) env) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (match (v_stripEraseHead (v_peelLams dtb__83)) with
  | Core_dTerm.C_Term_TCon (dtb__84, dtb__85) -> (if (dtb__84 = ctor) then (match ((v_nthTerm k) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_firstOf) dtb__85)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__86) -> (if (v_isEffBuilder dtb__86) then (B_dData_dMaybe.C_Maybe_Just (dtb__86)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 502 "Vuna/Compiler/Lowering/Program.vuna"
let v_runtimeArg = (fun (p : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased (B_dData_dTuple_dOps.v_secondOf p))))

# 506 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_dictNameOf = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__87, dtb__88, dtb__89, dtb__90) -> (if (Core_dTerm.v_rigIsErased dtb__89) then (v_dictNameOf dtb__87) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core_dTerm.C_Term_TGlobal (dtb__91) -> (B_dData_dMaybe.C_Maybe_Just (dtb__91))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 512 "Vuna/Compiler/Lowering/Program.vuna"
let v_effFieldAppIn = (fun (env : Lowering_dEnv.t_LwEnv) (t : Core_dTerm.t_Term) -> (match (Lowering_dChecks.v_flattenAppSpine t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__92; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__93 } -> (match dtb__92 with
  | Core_dTerm.C_Term_TGlobal (dtb__94) -> (let nd_uscrut7 = (v_projFieldOf ((Lowering_dEnv.v_lwDefBodyOf dtb__94) env)) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__95) -> (match dtb__95 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__96; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__97 } -> (let nd_uscrut14 = ((B_dData_dList.v_filter v_runtimeArg) dtb__93) in (match nd_uscrut14 with
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dList.C_List__x58__x58_ (dtb__98, dtb__99) -> (match dtb__98 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__101 } -> (match (v_dictNameOf dtb__100) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__102) -> (match ((((v_dictFieldOf env) dtb__102) dtb__96) dtb__97) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__103) -> (B_dData_dMaybe.C_Maybe_Just (((v_foldAppTerm dtb__103) dtb__99)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 593 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_irAppArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__104, dtb__105, dtb__106) -> (v_irAppArgs dtb__106)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__107, dtb__108, dtb__109) -> ((B_dData_dList.v_append (v_irAppArgs dtb__108)) (B_dData_dList.C_List__x58__x58_ (dtb__109, B_dData_dList.C_List_Nil)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__110, dtb__111) -> dtb__111
  | _ -> B_dData_dList.C_List_Nil
))

# 583 "Vuna/Compiler/Lowering/Program.vuna"
let v_wrapRtLocIfRaises = (fun (sp : Base_dSource.t_Span) (sym : Vuna_dIr_dSym.t_IrRtSym) (inner : Vuna_dIr_dModel.t_Ir) -> (if (if (Base_dSource.v_isSpanEmpty sp) then true else (B_dData_dBool.v_not ((Vuna_dIr_dRuntime.v_irRtAppMayRaise sym) (v_irAppArgs inner)))) then inner else (Vuna_dIr_dModel.C_Ir_IrRtApp (Vuna_dIr_dRuntime.v_irRtLocSym, (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrStr ((Base_dSource.v_spanFile sp))), (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((Base_dSource.v_spanStartLine sp))), (B_dData_dList.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((Base_dSource.v_spanStartCol sp))), (B_dData_dList.C_List__x58__x58_ (inner, B_dData_dList.C_List_Nil))))))))))))

# 599 "Vuna/Compiler/Lowering/Program.vuna"
let v_appTyOf = (fun (env : Lowering_dEnv.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (f : Core_dTerm.t_Term) -> (let nd_uscrut3 = (((Lowering_dTy.v_annotRunCalleeTy env) binders) f) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__112) -> (match dtb__112 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__113, dtb__114) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__112; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__114 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 606 "Vuna/Compiler/Lowering/Program.vuna"
let v_appTyOfIr = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irResultTyOf ir) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__115) -> (match dtb__115 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__116, dtb__117) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__115; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__117 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 612 "Vuna/Compiler/Lowering/Program.vuna"
let v_justAppTy = (fun (mc0 : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__118) -> (B_dData_dMaybe.C_Maybe_Just (dtb__118))
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque }))
  | _ -> failwith "DT: impossible branch"
))

# 616 "Vuna/Compiler/Lowering/Program.vuna"
let v_appTyFrom = (fun (env : Lowering_dEnv.t_LwEnv) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (f : Core_dTerm.t_Term) (irF : Vuna_dIr_dModel.t_Ir) -> (match (((v_appTyOf env) binders) f) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__119) -> (B_dData_dMaybe.C_Maybe_Just (dtb__119))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_appTyOfIr irF)
  | _ -> failwith "DT: impossible branch"
))

# 660 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_irHeadRtSym = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__120, dtb__121, dtb__122) -> (v_irHeadRtSym dtb__122)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__123, dtb__124, dtb__125) -> (v_irHeadRtSym dtb__124)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__126) -> (B_dData_dMaybe.C_Maybe_Just (dtb__126))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 653 "Vuna/Compiler/Lowering/Program.vuna"
let v_wrapAppLocIfRaises = (fun (sp : Base_dSource.t_Span) (irF : Vuna_dIr_dModel.t_Ir) (app : Vuna_dIr_dModel.t_Ir) -> (match (v_irHeadRtSym irF) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__127) -> (((v_wrapRtLocIfRaises sp) dtb__127) app)
  | B_dData_dMaybe.C_Maybe_Nothing -> app
  | _ -> failwith "DT: impossible branch"
))

# 716 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_concatLeavesGo = (fun (mc0 : Core_dTerm.t_Term) (mc1 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__128, dtb__129, dtb__130, dtb__131) -> (match dtb__128 with
  | Core_dTerm.C_Term_TApp (dtb__132, dtb__133, dtb__134, dtb__135) -> (let whole = (Core_dTerm.C_Term_TApp ((Core_dTerm.C_Term_TApp (dtb__132, dtb__133, dtb__134, Base_dSource.v_spanEmpty)), dtb__129, dtb__130, Base_dSource.v_spanEmpty)) in (if (if (Core_dTerm.v_rigIsErased dtb__134) then true else (Core_dTerm.v_rigIsErased dtb__130)) then (B_dData_dList.C_List__x58__x58_ (whole, mc1)) else (match dtb__132 with
  | Core_dTerm.C_Term_TGlobal (dtb__136) -> (if (dtb__136 = "++") then ((v_concatLeavesGo dtb__133) ((v_concatLeavesGo dtb__129) mc1)) else (B_dData_dList.C_List__x58__x58_ (whole, mc1)))
  | _ -> (B_dData_dList.C_List__x58__x58_ (whole, mc1))
)))
  | _ -> (B_dData_dList.C_List__x58__x58_ (mc0, mc1))
)
  | _ -> (B_dData_dList.C_List__x58__x58_ (mc0, mc1))
))

# 713 "Vuna/Compiler/Lowering/Program.vuna"
let v_concatLeavesIn = (fun (t : Core_dTerm.t_Term) -> ((v_concatLeavesGo t) B_dData_dList.C_List_Nil))

# 703 "Vuna/Compiler/Lowering/Program.vuna"
let v_flattenConcatChainIn = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__137, dtb__138, dtb__139, dtb__140) -> (match dtb__137 with
  | Core_dTerm.C_Term_TApp (dtb__141, dtb__142, dtb__143, dtb__144) -> (if (if (Core_dTerm.v_rigIsErased dtb__143) then true else (Core_dTerm.v_rigIsErased dtb__139)) then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__141 with
  | Core_dTerm.C_Term_TGlobal (dtb__145) -> (if (dtb__145 = "++") then (B_dData_dMaybe.C_Maybe_Just (((B_dData_dList.v_append (v_concatLeavesIn dtb__142)) (v_concatLeavesIn dtb__138)))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 747 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_allRuntimeArgs = (fun (mc0 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__146, dtb__147) -> (match dtb__146 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__148; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__149 } -> (if (B_dData_dBool.v_not (Core_dTerm.v_rigIsErased dtb__149)) then (v_allRuntimeArgs dtb__147) else false)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 730 "Vuna/Compiler/Lowering/Program.vuna"
let v_flattenIntrinsicAppIn = (fun (t : Core_dTerm.t_Term) -> (match (Lowering_dChecks.v_flattenAppSpine t) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__150; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__151 } -> (if (v_allRuntimeArgs dtb__151) then (match dtb__150 with
  | Core_dTerm.C_Term_TGlobal (dtb__152) -> (if ((Vuna_dIr_dModel.v_irInlineArity dtb__152) > 0) then (match (Vuna_dIr_dSym.v_irRtSymOfText dtb__152) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__153; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__151 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
))

# 751 "Vuna/Compiler/Lowering/Program.vuna"
let v_inlineArityMatchesIn = (fun (name : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if ((Vuna_dIr_dModel.v_irInlineArity name) <= 0) then false else ((Lowering_dEnv.v_listLength args) = (Vuna_dIr_dModel.v_irInlineArity name))))

# 770 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_alignCtorArgsFull = (fun (mc0 : string) (mc1 : bool B_dData_dList.t_List) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__154, dtb__155) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__156, dtb__157) -> (match dtb__156 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 } -> (if ((Lowering_dTy.v_flagMatchesRigIn dtb__154) dtb__159) then (if dtb__154 then ((Base_dCommon.v_bind (((v_alignCtorArgsFull mc0) dtb__155) dtb__157)) (fun (ts : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__158; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__159 }, ts)))))) else (((v_alignCtorArgsFull mc0) dtb__155) dtb__157)) else (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc0; ": argument rig disagrees with its shape"])))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if dtb__154 then (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc0; ": application has fewer arguments than its shape"])) else (((v_alignCtorArgsFull mc0) dtb__155) B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__160, dtb__161) -> (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc0; ": application has more arguments than its shape"]))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 790 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_alignCtorArgsKept = (fun (mc0 : string) (mc1 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__162, dtb__163) -> (match dtb__162 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__165 } -> (if (Core_dTerm.v_rigIsErased dtb__165) then (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc0; ": kept-field arguments include an erased position"])) else ((Base_dCommon.v_bind ((v_alignCtorArgsKept mc0) dtb__163)) (fun (ts : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__164; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__165 }, ts)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 761 "Vuna/Compiler/Lowering/Program.vuna"
let v_alignCtorArgs = (fun (label : string) (flags : bool B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (let nd_uscrut3 = ((Lowering_dTy.v_ctorArgShapeOf (Lowering_dEnv.v_listLength args)) flags) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["constructor "; label; ": argument count matches neither full telescope nor kept fields"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (match dtb__166 with
  | Lowering_dTy.C_CtorArgShape_CtorArgsKept -> ((v_alignCtorArgsKept label) args)
  | Lowering_dTy.C_CtorArgShape_CtorArgsFull -> (((v_alignCtorArgsFull label) flags) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 818 "Vuna/Compiler/Lowering/Program.vuna"
let v_ctorArgIr = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc1 : bool) (mc2 : Vuna_dIr_dModel.t_Ir) -> (if mc1 then (Vuna_dIr_dModel.C_Ir_IrCast (mc0, (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)), mc2)) else mc2))

# 823 "Vuna/Compiler/Lowering/Program.vuna"
let[@tail_mod_cons] rec v_ctorOpaqueKeptFlags = (fun (mc0 : bool B_dData_dList.t_List) (mc1 : bool B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__167, dtb__168) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__169, dtb__170) -> (if dtb__167 then (B_dData_dList.C_List__x58__x58_ (dtb__169, ((v_ctorOpaqueKeptFlags dtb__168) dtb__170))) else ((v_ctorOpaqueKeptFlags dtb__168) dtb__170))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 923 "Vuna/Compiler/Lowering/Program.vuna"
let v_vecOp1 = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) (a : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (Vuna_dIr_dModel.C_Ir_IrRt (sym)), a)))

# 927 "Vuna/Compiler/Lowering/Program.vuna"
let v_vecOp2 = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), ((v_vecOp1 sym) a), b)))

# 931 "Vuna/Compiler/Lowering/Program.vuna"
let v_vecOp3 = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) (a : Vuna_dIr_dModel.t_Ir) (b : Vuna_dIr_dModel.t_Ir) (c : Vuna_dIr_dModel.t_Ir) -> (Vuna_dIr_dModel.C_Ir_IrApp ((B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.C_IrTy_IrTyOpaque })), (((v_vecOp2 sym) a) b), c)))

# 904 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerConAppFinish = (fun (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (family : string) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (irs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (if ((env).Lowering_dEnv.f_LwEnv_lwShared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat then (family = Base_dIntrinsics.v_vecTypeName) else false) then (if ((Base_dSource.v_lastSeg c) = "Nil") then (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtArrayEmpty)))); B_dData_dTuple.f_Tuple2_t2_u1 = st })) else (if ((Base_dSource.v_lastSeg c) = "::") then (let nd_uscrut6 = irs in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__171, dtb__172) -> (match dtb__172 with
  | B_dData_dList.C_List__x58__x58_ (dtb__173, dtb__174) -> (match dtb__174 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ((((v_vecOp3 (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtArrayInsertAt))) dtb__173) (Vuna_dIr_dModel.C_Ir_IrInt (0))) dtb__171); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> (Base_dDiag.v_icInternal "Vec cons must have exactly two runtime arguments")
)
  | _ -> (Base_dDiag.v_icInternal "Vec cons must have exactly two runtime arguments")
)
  | _ -> (Base_dDiag.v_icInternal "Vec cons must have exactly two runtime arguments")
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (family, c, (((Lowering_dTy.v_ctorTypeArgsOf env) c) args), irs)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))) else (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) family) (env).Lowering_dEnv.f_LwEnv_lwUnboxed) then (let nd_uscrut6 = irs in (match nd_uscrut6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__175, dtb__176) -> (match dtb__176 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__175; B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (family, c, (((Lowering_dTy.v_ctorTypeArgsOf env) c) args), irs)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)
  | _ -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (family, c, (((Lowering_dTy.v_ctorTypeArgsOf env) c) args), irs)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
)) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (family, c, (((Lowering_dTy.v_ctorTypeArgsOf env) c) args), irs)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))))

# 944 "Vuna/Compiler/Lowering/Program.vuna"
let v_aeEnvOf = (fun (mc0 : t_AltEnvIn) -> (match mc0 with
  | { f_AltEnvIn_aeEnv = dtb__177; f_AltEnvIn_aePats = dtb__178; f_AltEnvIn_aeSt = dtb__179 } -> dtb__177
  | _ -> failwith "DT: impossible branch"
))

# 947 "Vuna/Compiler/Lowering/Program.vuna"
let v_aePatsOf = (fun (mc0 : t_AltEnvIn) -> (match mc0 with
  | { f_AltEnvIn_aeEnv = dtb__180; f_AltEnvIn_aePats = dtb__181; f_AltEnvIn_aeSt = dtb__182 } -> dtb__181
  | _ -> failwith "DT: impossible branch"
))

# 950 "Vuna/Compiler/Lowering/Program.vuna"
let v_aeStOf = (fun (mc0 : t_AltEnvIn) -> (match mc0 with
  | { f_AltEnvIn_aeEnv = dtb__183; f_AltEnvIn_aePats = dtb__184; f_AltEnvIn_aeSt = dtb__185 } -> dtb__185
  | _ -> failwith "DT: impossible branch"
))

# 953 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_altEnvGo = (fun (mc0 : t_LwSt) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc2 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__186, dtb__187) -> (match dtb__186 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__188; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__189 } -> (if (Core_dTerm.v_rigIsErased dtb__189) then ((((v_altEnvGo mc0) (B_dData_dList.C_List__x58__x58_ (Vuna_dIr_dModel.v_mkIrBinderErased, mc1))) dtb__187) mc3) else (let fresh = (mc0).f_LwSt_lwNext in (let bid = (mc0).f_LwSt_lwBinder in (let b = ((Vuna_dIr_dModel.v_mkIrBinderArm bid) fresh) in ((((v_altEnvGo { f_LwSt_lwNext = (fresh + 1); f_LwSt_lwBinder = (bid + 1) }) (B_dData_dList.C_List__x58__x58_ (b, mc1))) dtb__187) (B_dData_dList.C_List__x58__x58_ (b, mc3)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> { f_AltEnvIn_aeEnv = mc1; f_AltEnvIn_aePats = (B_dData_dList.v_reverse mc3); f_AltEnvIn_aeSt = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 965 "Vuna/Compiler/Lowering/Program.vuna"
let v_altEnvIn = (fun (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((((v_altEnvGo st) outer) tele) B_dData_dList.C_List_Nil))

# 979 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_altEnvFullIn = (fun (mc0 : t_LwSt) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : bool B_dData_dList.t_List) (mc5 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__190, dtb__191) -> (match dtb__190 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__192; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__193 } -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc1; ": case branch has more binders than its shape"]))
  | B_dData_dList.C_List__x58__x58_ (dtb__194, dtb__195) -> (if ((Lowering_dTy.v_flagMatchesRigIn dtb__194) dtb__193) then (if dtb__194 then (let fresh = (mc0).f_LwSt_lwNext in (let bid = (mc0).f_LwSt_lwBinder in (let b = ((Vuna_dIr_dModel.v_mkIrBinderArm bid) fresh) in ((((((v_altEnvFullIn { f_LwSt_lwNext = (fresh + 1); f_LwSt_lwBinder = (bid + 1) }) mc1) (B_dData_dList.C_List__x58__x58_ (b, mc2))) dtb__191) dtb__195) (B_dData_dList.C_List__x58__x58_ (b, mc5)))))) else ((((((v_altEnvFullIn mc0) mc1) (B_dData_dList.C_List__x58__x58_ (Vuna_dIr_dModel.v_mkIrBinderErased, mc2))) dtb__191) dtb__195) mc5)) else (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc1; ": case branch binder rig disagrees with its shape"])))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc4 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ f_AltEnvIn_aeEnv = mc2; f_AltEnvIn_aePats = (B_dData_dList.v_reverse mc5); f_AltEnvIn_aeSt = mc0 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__196, dtb__197) -> (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc1; ": case branch has fewer binders than its shape"]))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1000 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_altEnvKeptIn = (fun (mc0 : t_LwSt) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc3 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc4 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__198, dtb__199) -> (match dtb__198 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__200; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__201 } -> (if (Core_dTerm.v_rigIsErased dtb__201) then (Base_dDiag.v_icInternal (String.concat "" ["constructor "; mc1; ": kept-field branch has an erased binder"])) else (let fresh = (mc0).f_LwSt_lwNext in (let bid = (mc0).f_LwSt_lwBinder in (let b = ((Vuna_dIr_dModel.v_mkIrBinderArm bid) fresh) in (((((v_altEnvKeptIn { f_LwSt_lwNext = (fresh + 1); f_LwSt_lwBinder = (bid + 1) }) mc1) (B_dData_dList.C_List__x58__x58_ (b, mc2))) dtb__199) (B_dData_dList.C_List__x58__x58_ (b, mc4)))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ f_AltEnvIn_aeEnv = mc2; f_AltEnvIn_aePats = (B_dData_dList.v_reverse mc4); f_AltEnvIn_aeSt = mc0 }))
  | _ -> failwith "DT: impossible branch"
))

# 970 "Vuna/Compiler/Lowering/Program.vuna"
let v_altEnvCheckedIn = (fun (st : t_LwSt) (label : string) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (binders : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (flags : bool B_dData_dList.t_List) -> (let nd_uscrut5 = ((Lowering_dTy.v_ctorArgShapeOf (Lowering_dEnv.v_listLength binders)) flags) in (match nd_uscrut5 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["constructor "; label; ": case branch binder count matches neither full telescope nor kept fields"]))
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> (match dtb__202 with
  | Lowering_dTy.C_CtorArgShape_CtorArgsKept -> (((((v_altEnvKeptIn st) label) outer) binders) B_dData_dList.C_List_Nil)
  | Lowering_dTy.C_CtorArgShape_CtorArgsFull -> ((((((v_altEnvFullIn st) label) outer) binders) flags) B_dData_dList.C_List_Nil)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 1013 "Vuna/Compiler/Lowering/Program.vuna"
let v_binderWithTy = (fun (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (b : Vuna_dIr_dModel.t_IrBinder) -> (if (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased then { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (b).Vuna_dIr_dModel.f_IrBinder_irBinderName; Vuna_dIr_dModel.f_IrBinder_irBinderErased = true; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } else { Vuna_dIr_dModel.f_IrBinder_irBinderId = (b).Vuna_dIr_dModel.f_IrBinder_irBinderId; Vuna_dIr_dModel.f_IrBinder_irBinderName = (b).Vuna_dIr_dModel.f_IrBinder_irBinderName; Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (v_justTy ty) }))

# 1020 "Vuna/Compiler/Lowering/Program.vuna"
let[@tail_mod_cons] rec v_typedPats = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__203, dtb__204) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__205, dtb__206) -> (B_dData_dList.C_List__x58__x58_ (((v_binderWithTy (B_dData_dMaybe.C_Maybe_Just (dtb__203))) dtb__205), ((v_typedPats dtb__204) dtb__206)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1025 "Vuna/Compiler/Lowering/Program.vuna"
let v_typedPatsAll = (fun (ty : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (bs : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> ((v_binderWithTy ty) b))) bs))

# 1030 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_armTyTblOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__207, dtb__208) -> (let tail = (v_armTyTblOf dtb__208) in (match (dtb__207).Vuna_dIr_dModel.f_IrBinder_irBinderName with
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__209) -> (match (dtb__207).Vuna_dIr_dModel.f_IrBinder_irBinderTy with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__209; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__210 }, tail))
  | B_dData_dMaybe.C_Maybe_Nothing -> tail
  | _ -> failwith "DT: impossible branch"
)
  | _ -> tail
))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1051 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lookupArmTy = (fun (mc0 : int) (mc1 : (int, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__211, dtb__212) -> (match dtb__211 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__213; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__214 } -> (if (dtb__213 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__214)) else ((v_lookupArmTy mc0) dtb__212))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1042 "Vuna/Compiler/Lowering/Program.vuna"
let v_retagArmBinder = (fun (tbl : (int, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (b : Vuna_dIr_dModel.t_IrBinder) -> (match (b).Vuna_dIr_dModel.f_IrBinder_irBinderName with
  | Vuna_dIr_dModel.C_IrBName_IrBArm (dtb__215) -> (match ((v_lookupArmTy dtb__215) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> ((v_binderWithTy (B_dData_dMaybe.C_Maybe_Just (dtb__216))) b)
  | B_dData_dMaybe.C_Maybe_Nothing -> b
  | _ -> failwith "DT: impossible branch"
)
  | _ -> b
))

# 1055 "Vuna/Compiler/Lowering/Program.vuna"
let[@tail_mod_cons] rec v_retagArmEnv = (fun (mc0 : (int, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__217, dtb__218) -> (B_dData_dList.C_List__x58__x58_ (((v_retagArmBinder mc0) dtb__217), ((v_retagArmEnv mc0) dtb__218)))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1059 "Vuna/Compiler/Lowering/Program.vuna"
let v_retagAltEnv = (fun (mc0 : t_AltEnvIn) (mc1 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> (match mc0 with
  | { f_AltEnvIn_aeEnv = dtb__219; f_AltEnvIn_aePats = dtb__220; f_AltEnvIn_aeSt = dtb__221 } -> { f_AltEnvIn_aeEnv = ((v_retagArmEnv (v_armTyTblOf mc1)) dtb__219); f_AltEnvIn_aePats = mc1; f_AltEnvIn_aeSt = dtb__221 }
  | _ -> failwith "DT: impossible branch"
))

# 1066 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_hasFallbackAlt = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__222, dtb__223) -> (if ((Core_dTerm.v_caseAltName dtb__222) = "") then true else (v_hasFallbackAlt dtb__223))
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1070 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_allCatchAll = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__224, dtb__225) -> (if ((Core_dTerm.v_caseAltName dtb__224) = "") then (v_allCatchAll dtb__225) else false)
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1075 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerUnboxedCaseAlt = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__226, dtb__227) -> (if ((Core_dTerm.v_caseAltName dtb__226) = "") then B_dData_dMaybe.C_Maybe_Nothing else (let name = (Core_dTerm.v_caseAltName dtb__226) in (let nd_uscrut6 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (mc0).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__228) -> (match dtb__228 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__229; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__230 } -> (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__229) (mc0).Lowering_dEnv.f_LwEnv_lwUnboxed) then (if (v_allCatchAll dtb__227) then (B_dData_dMaybe.C_Maybe_Just (dtb__226)) else B_dData_dMaybe.C_Maybe_Nothing) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1123 "Vuna/Compiler/Lowering/Program.vuna"
let v_armResultTyOf = (fun (env : Lowering_dEnv.t_LwEnv) (bound : t_AltEnvIn) (bodyIr : Vuna_dIr_dModel.t_Ir) (coreBody : Core_dTerm.t_Term) -> (match (Vuna_dIr_dModel.v_irResultTyOf bodyIr) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__231) -> (B_dData_dMaybe.C_Maybe_Just (dtb__231))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match bodyIr with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__232) -> (match (((Lowering_dTy.v_annotGlobalTy env) (v_aeEnvOf bound)) dtb__232) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__233) -> (B_dData_dMaybe.C_Maybe_Just (dtb__233))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((Lowering_dTy.v_annotRunTyOf env) (v_aeEnvOf bound)) coreBody)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (((Lowering_dTy.v_annotRunTyOf env) (v_aeEnvOf bound)) coreBody)
)
  | _ -> failwith "DT: impossible branch"
))

# 1197 "Vuna/Compiler/Lowering/Program.vuna"
let v_isNatCtorName = (fun (name : string) -> (if (if (if (name = Base_dIntrinsics.v_natZeroCtor) then true else (name = Base_dIntrinsics.v_natSuccCtor)) then true else (name = Base_dIntrinsics.v_finZeroCtor)) then true else (name = Base_dIntrinsics.v_finSuccCtor)))

# 1205 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_natCaseAllCtors = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__234, dtb__235) -> (if ((Core_dTerm.v_caseAltName dtb__234) = "") then (v_natCaseAllCtors dtb__235) else (let name = (Core_dTerm.v_caseAltName dtb__234) in (if (v_isNatCtorName name) then (v_natCaseAllCtors dtb__235) else false)))
  | B_dData_dList.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1212 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_natCaseHasCtor = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__236, dtb__237) -> (if ((Core_dTerm.v_caseAltName dtb__236) = "") then (v_natCaseHasCtor dtb__237) else true)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1201 "Vuna/Compiler/Lowering/Program.vuna"
let v_natCaseApplies = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> false
  | _ -> (if (v_natCaseAllCtors mc0) then (v_natCaseHasCtor mc0) else false)
))

# 1219 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_findAltBy = (fun (mc0 : string) (mc1 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__238, dtb__239) -> (if ((Core_dTerm.v_caseAltName dtb__238) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__238)) else ((v_findAltBy mc0) dtb__239))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1224 "Vuna/Compiler/Lowering/Program.vuna"
let v_firstAltOf = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dMaybe.t_Maybe) (mc1 : Core_dTerm.t_CaseAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> mc1
  | B_dData_dMaybe.C_Maybe_Just (dtb__240) -> (B_dData_dMaybe.C_Maybe_Just (dtb__240))
  | _ -> failwith "DT: impossible branch"
))

# 1228 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_findCatchAllAlt = (fun (mc0 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__241, dtb__242) -> (if ((Core_dTerm.v_caseAltName dtb__241) = "") then (B_dData_dMaybe.C_Maybe_Just (dtb__241)) else (v_findCatchAllAlt dtb__242))
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1318 "Vuna/Compiler/Lowering/Program.vuna"
let v_isFlatVecScrutTy = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (match dtb__243 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__244, dtb__245) -> (if ((mc0).Lowering_dEnv.f_LwEnv_lwShared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat then (dtb__244 = Base_dIntrinsics.v_vecTypeName) else false)
  | _ -> false
)
  | _ -> false
))

# 1329 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_anyVecArm = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__246, dtb__247) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__246) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__248) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__248) = Base_dIntrinsics.v_vecTypeName) then true else (v_anyVecArm dtb__247))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_anyVecArm dtb__247)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1326 "Vuna/Compiler/Lowering/Program.vuna"
let v_flatVecArms = (fun (env : Lowering_dEnv.t_LwEnv) (arms : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if ((env).Lowering_dEnv.f_LwEnv_lwShared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat then (v_anyVecArm arms) else false))

# 1372 "Vuna/Compiler/Lowering/Program.vuna"
let v_hasAlt = (fun mc0 -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__249) -> true
  | _ -> failwith "DT: impossible branch"
))

# 1377 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_findFlatVecAlt = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__250, dtb__251) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__250) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__252) -> (if ((Base_dSource.v_lastSeg (B_dData_dTuple_dOps.v_secondOf dtb__252)) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__250)) else ((v_findFlatVecAlt mc0) dtb__251))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_findFlatVecAlt mc0) dtb__251)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1385 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_findFlatVecCatchAll = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__253, dtb__254) -> (match (Vuna_dIr_dModel.v_irAltCtorOf dtb__253) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__253))
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> (v_findFlatVecCatchAll dtb__254)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1338 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerFlatVecCase = (fun (scrut : Vuna_dIr_dModel.t_Ir) (arms : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) (_uresultTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (let consAlt = ((v_findFlatVecAlt "::") arms) in (let nilAlt = ((v_findFlatVecAlt "Nil") arms) in (let catchAlt = (v_findFlatVecCatchAll arms) in (let catchBody = (match catchAlt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__262) -> (match (Vuna_dIr_dModel.v_irAltBindersOf dtb__262) with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.v_irAltBodyOf dtb__262)))
  | dtb__263 -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrLet (dtb__263, scrut, (Vuna_dIr_dModel.v_irAltBodyOf dtb__262)))))
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_Ir_IrInt (0))))
  | _ -> failwith "DT: impossible branch"
) in (let needBranch = (if (if (v_hasAlt nilAlt) then (if (v_hasAlt consAlt) then true else (v_hasAlt catchAlt)) else false) then true else (if (v_hasAlt consAlt) then (v_hasAlt catchAlt) else false)) in ((Base_dCommon.v_bind catchBody) (fun (catchB : Vuna_dIr_dModel.t_Ir) -> (let nilB = (match nilAlt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__261) -> (Vuna_dIr_dModel.v_irAltBodyOf dtb__261)
  | B_dData_dMaybe.C_Maybe_Nothing -> catchB
  | _ -> failwith "DT: impossible branch"
) in (match consAlt with
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> (let nd_uscrut12 = (Vuna_dIr_dModel.v_irAltBindersOf dtb__256) in (match nd_uscrut12 with
  | B_dData_dList.C_List__x58__x58_ (dtb__257, dtb__258) -> (match dtb__258 with
  | B_dData_dList.C_List__x58__x58_ (dtb__259, dtb__260) -> (match dtb__260 with
  | B_dData_dList.C_List_Nil -> (let consB = (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (dtb__257, B_dData_dList.C_List_Nil)), (((v_vecOp2 (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtArrayGet))) scrut) (Vuna_dIr_dModel.C_Ir_IrInt (0))), (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dList.C_List__x58__x58_ (dtb__259, B_dData_dList.C_List_Nil)), (((v_vecOp2 (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtArrayRemoveAt))) scrut) (Vuna_dIr_dModel.C_Ir_IrInt (0))), (Vuna_dIr_dModel.v_irAltBodyOf dtb__256))))) in (Base_dDiag.C_Check_OkC ((if needBranch then (Vuna_dIr_dModel.C_Ir_IrIf ((((v_vecOp2 (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEqInt))) ((v_vecOp1 (Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtArrayLength))) scrut)) (Vuna_dIr_dModel.C_Ir_IrInt (0))), nilB, consB)) else consB))))
  | _ -> (Base_dDiag.v_icInternal "Vec cons arm must bind head and tail")
)
  | _ -> (Base_dDiag.v_icInternal "Vec cons arm must bind head and tail")
)
  | _ -> (Base_dDiag.v_icInternal "Vec cons arm must bind head and tail")
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC (nilB))
  | _ -> failwith "DT: impossible branch"
))))))))))

# 1392 "Vuna/Compiler/Lowering/Program.vuna"
let v_isUnboxedScrutTy = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__264) -> (match dtb__264 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__265, dtb__266) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__265) (mc0).Lowering_dEnv.f_LwEnv_lwUnboxed)
  | _ -> false
)
  | _ -> false
))

# 1409 "Vuna/Compiler/Lowering/Program.vuna"
let v_recordProjVarIn = (fun (i : int) -> ("@vuna@record@proj" ^ (string_of_int i)))

# 1412 "Vuna/Compiler/Lowering/Program.vuna"
let[@tail_mod_cons] rec v_projBindersIn = (fun (mc0 : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__267, dtb__268) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (v_recordProjVarIn mc1); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__267) }, ((v_projBindersIn dtb__268) (mc1 + 1))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1419 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lookupRtLabelIn = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__269, dtb__270) -> (match dtb__269 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__271; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__272 } -> (if (dtb__271 = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__272)) else ((v_lookupRtLabelIn mc0) dtb__270))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1423 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lookupRtPosIn = (fun (mc0 : int) (mc1 : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : int) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__273, dtb__274) -> (match dtb__273 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__275; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__276 } -> (if (dtb__275 = mc0) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_lookupRtPosIn mc0) dtb__274) (mc2 + 1)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1427 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lookupRtPositionsIn = (fun (mc0 : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc1 : int B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__277, dtb__278) -> (match (((v_lookupRtPosIn dtb__277) mc0) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__279) -> ((Base_dCommon.v_bind ((v_lookupRtPositionsIn mc0) dtb__278)) (fun (ps : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC ((B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__277; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__279 }, ps))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal (String.concat "" ["record update targets field index "; (string_of_int dtb__277); ", which has no runtime field"]))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (B_dData_dList.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1436 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_nthOpqArgIn = (fun (mc0 : int) (mc1 : bool B_dData_dList.t_List) (mc2 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__280, dtb__281) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__282, dtb__283) -> (match dtb__282 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__284; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__285 } -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__284)) else (((v_nthOpqArgIn (mc0 - 1)) dtb__281) dtb__283))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1447 "Vuna/Compiler/Lowering/Program.vuna"
let v_eraseTele = (fun (_ub : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) -> Vuna_dIr_dModel.v_mkIrBinderErased)

# 1444 "Vuna/Compiler/Lowering/Program.vuna"
let v_recordAltBindersIn = (fun (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) -> ((B_dData_dList.v_append (B_dData_dList.v_reverse ((B_dData_dList.v_map v_eraseTele) tele))) binders))

# 80 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lowerTermFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (match t with
  | Core_dTerm.C_Term_TVar (dtb__286, dtb__287, dtb__288) -> (match ((v_runtimeBinderAt dtb__287) binders) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__289) -> (if (v_binderErasedOf dtb__289) then (Base_dDiag.v_icInternal (String.concat "" ["erased binder "; dtb__286; ": runtime idx "; (string_of_int dtb__287); " of "; (string_of_int (Lowering_dEnv.v_listLength binders)); " binders"])) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrVar (dtb__289)); B_dData_dTuple.f_Tuple2_t2_u1 = st })))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "unbound runtime variable")
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TGlobal (dtb__290) -> ((Base_dCommon.v_bind ((v_lowerGlobalRef env) dtb__290)) (fun (ir : Vuna_dIr_dModel.t_Ir) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }))))
  | Core_dTerm.C_Term_TInt (dtb__291) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (dtb__291)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Core_dTerm.C_Term_TNat (dtb__292) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (dtb__292)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Core_dTerm.C_Term_TStr (dtb__293) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrStr (dtb__293)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Core_dTerm.C_Term_TFloat (dtb__294) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__294)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Core_dTerm.C_Term_TBool (dtb__295) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrBool (dtb__295)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | Core_dTerm.C_Term_TIf (dtb__296, dtb__297, dtb__298) -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) binders) dtb__296)) (fun (pc : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__299; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__300 } -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) dtb__300) binders) dtb__297)) (fun (pt : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pt with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__301; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__302 } -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) dtb__302) binders) dtb__298)) (fun (pe : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pe with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__303; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__304 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf (dtb__299, dtb__301, dtb__303)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__304 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | Core_dTerm.C_Term_TLam (dtb__305, dtb__306, dtb__307, dtb__308, dtb__309) -> (((((((((v_lowerLamFuel (fuel - 1)) env) st) binders) dtb__305) dtb__306) dtb__307) dtb__308) dtb__309)
  | Core_dTerm.C_Term_TApp (dtb__310, dtb__311, dtb__312, dtb__313) -> ((((((((v_lowerAppFuel (fuel - 1)) env) st) binders) dtb__310) dtb__311) dtb__312) dtb__313)
  | Core_dTerm.C_Term_TCon (dtb__314, dtb__315) -> ((((((v_lowerConAppFuel (fuel - 1)) env) st) binders) dtb__314) dtb__315)
  | Core_dTerm.C_Term_TMk (dtb__316, dtb__317) -> ((((((v_lowerConAppFuel (fuel - 1)) env) st) binders) dtb__316) dtb__317)
  | Core_dTerm.C_Term_TRecord (dtb__318, dtb__319) -> (((((v_lowerTermFuel (fuel - 1)) env) st) binders) ((v_recordTermAsAppIn (Core_dTerm.C_Term_TGlobal (dtb__318))) dtb__319))
  | Core_dTerm.C_Term_TCase (dtb__320, dtb__321) -> ((((((v_lowerCaseFuel (fuel - 1)) env) st) binders) dtb__320) dtb__321)
  | Core_dTerm.C_Term_TRecUpd (dtb__322, dtb__323, dtb__324, dtb__325, dtb__326) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__323) (env).Lowering_dEnv.f_LwEnv_lwRecordFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__327) -> ((((((((((v_lowerRecordUpdateFuel (fuel - 1)) env) st) binders) dtb__322) dtb__323) dtb__324) dtb__327) dtb__325) dtb__326)
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_lowerTermFuel (fuel - 1)) env) st) binders) (Core_dTerm.C_Term_TCase (dtb__322, (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = dtb__323; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs dtb__324); Core_dTerm.f_CaseAlt_caseAltBody = dtb__326 }, B_dData_dList.C_List_Nil)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TProj (dtb__328, dtb__329, dtb__330, dtb__331, dtb__332) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) dtb__329) (env).Lowering_dEnv.f_LwEnv_lwRecordFields) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__333) -> ((Base_dCommon.v_bind ((v_recordFieldNameAt dtb__332) dtb__333)) (fun (label : string) -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) binders) dtb__328)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__334; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 } -> ((Base_dCommon.v_bind ((Lowering_dTy.v_ctorKeptFieldTys env) dtb__329)) (fun (fieldTys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (let args = (Vuna_dIr_dModel.v_irTyDataArgsOf (((Lowering_dTy.v_annotRunTyOf env) binders) dtb__328)) in (let resTy = (match (((v_lookupRtPosIn dtb__332) dtb__333) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__336) -> ((Vuna_dIr_dModel.v_irTyAt ((B_dData_dList.v_map (Vuna_dIr_dModel.v_irTySubstVars args)) fieldTys)) dtb__336)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj (dtb__334, dtb__329, label, (v_justTy resTy))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__335 }))))))
  | _ -> failwith "DT: impossible branch"
)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((((((v_lowerProjAsCaseFuel (fuel - 1)) env) st) binders) dtb__328) dtb__329) dtb__330) dtb__331) dtb__332)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Term_TPi (dtb__337, dtb__338, dtb__339, dtb__340, dtb__341) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TType (dtb__342) -> (Base_dDiagnostics_dCg.v_cgErr0 Base_dDiagnostics_dCg.C_CgErr_TypeUsedAtRuntime)
  | Core_dTerm.C_Term_TMeta (dtb__343) -> ((Base_dDiagnostics_dCg.v_cgErr1 (Base_dDiagnostics_dCg.C_CgErr_UnsolvedMetavarRuntime ((Lowering_dChecks.v_showMetaHint dtb__343)))) (Lowering_dChecks.v_showMetaHint dtb__343))
  | _ -> failwith "DT: impossible branch"
)))
# 288 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerLamFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (name : string) (rig : Core_dTerm.t_Rig) (slot : (Core_dTerm.t_LamMark, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe, Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) B_dData_dTuple.t_Tuple3 B_dData_dMaybe.t_Maybe) (sp : Base_dSource.t_Span) (body : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (match (v_collectLamChainIn (Core_dTerm.C_Term_TLam (name, rig, slot, sp, body))) with
  | { f_LamChainIn_lamChainBinders = dtb__344; f_LamChainIn_lamChainBody = dtb__345; f_LamChainIn_lamChainResultTy = dtb__346 } -> ((((((((v_lowerLamChainFuel fuel) env) st) binders) B_dData_dList.C_List_Nil) dtb__344) dtb__345) dtb__346)
  | _ -> failwith "DT: impossible branch"
)))
# 298 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerLamChainFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (hints : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) (params : t_LamParam B_dData_dList.t_List) (inner : Core_dTerm.t_Term) (resultTy : Core_dTerm.t_Term B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (let pb = (((((v_bindersOfParamsHint env) binders) hints) (st).f_LwSt_lwBinder) params) in (let bs = (B_dData_dTuple_dOps.v_firstOf pb) in (let stIds = { f_LwSt_lwNext = (st).f_LwSt_lwNext; f_LwSt_lwBinder = (B_dData_dTuple_dOps.v_secondOf pb) } in (let envB = ((B_dData_dList.v_append (B_dData_dList.v_reverse bs)) binders) in (let resultIr = (match resultTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Obj.magic B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Just (dtb__350) -> (match (((Lowering_dTy.v_annotTyOf env) envB) dtb__350) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__351) -> (B_dData_dMaybe.C_Maybe_Just (dtb__351))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_effResultTyOf dtb__350)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
) in ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) stIds) envB) inner)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__347; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 } -> (let resultIr2 = (match resultIr with
  | B_dData_dMaybe.C_Maybe_Just (dtb__349) -> resultIr
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.v_irResultTyOf dtb__347)
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (((B_dData_dList.v_filter (fun (x : Vuna_dIr_dModel.t_IrBinder) -> (B_dData_dBool.v_not (v_binderErasedOf x)))) bs), (v_justTy resultIr2), dtb__347)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__348 })))
  | _ -> failwith "DT: impossible branch"
))))))))))
# 533 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerAppFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (f : Core_dTerm.t_Term) (a : Core_dTerm.t_Term) (rig : Core_dTerm.t_Rig) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if (Core_dTerm.v_rigIsErased rig) then (((((v_lowerTermFuel (fuel - 1)) env) st) binders) f) else (let nd_uscrut8 = (Lowering_dChecks.v_flattenConApp (Core_dTerm.C_Term_TApp (f, a, rig, sp))) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_effFieldAppIn env) (Core_dTerm.C_Term_TApp (f, a, rig, sp))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__352) -> (((((v_lowerTermFuel (fuel - 1)) env) st) binders) dtb__352)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_flattenConcatChainIn (Core_dTerm.C_Term_TApp (f, a, rig, sp))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__353) -> (if ((Lowering_dEnv.v_listLength dtb__353) >= 3) then ((Base_dCommon.v_bind (((((v_lowerTermsFuel (fuel - 1)) env) st) binders) dtb__353)) (fun (p : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__354; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__354)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__355 }))
  | _ -> failwith "DT: impossible branch"
))) else ((((((v_lowerPlainAppFuel (fuel - 1)) env) st) binders) (Core_dTerm.C_Term_TApp (f, a, rig, sp))) sp))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_lowerPlainAppFuel (fuel - 1)) env) st) binders) (Core_dTerm.C_Term_TApp (f, a, rig, sp))) sp)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__356) -> (match dtb__356 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__357; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__358 } -> ((((((v_lowerConAppFuel (fuel - 1)) env) st) binders) dtb__357) dtb__358)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 558 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerPlainAppFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (t : Core_dTerm.t_Term) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (match t with
  | Core_dTerm.C_Term_TApp (dtb__359, dtb__360, dtb__361, dtb__362) -> (let nd_uscrut10 = (v_flattenIntrinsicAppIn t) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((((v_lowerAppFallbackFuel (fuel - 1)) env) st) binders) dtb__359) dtb__360) dtb__361) sp)
  | B_dData_dMaybe.C_Maybe_Just (dtb__363) -> (match dtb__363 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__364; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__365 } -> (if ((v_inlineArityMatchesIn (Vuna_dIr_dSym.v_irRtSymText dtb__364)) dtb__365) then ((Base_dCommon.v_bind (((((v_lowerInlineArgsFuel (fuel - 1)) env) st) binders) dtb__365)) (fun (p : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__366; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__367 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_wrapRtLocIfRaises sp) dtb__364) (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__364, dtb__366))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__367 }))
  | _ -> failwith "DT: impossible branch"
))) else ((((((((v_lowerAppFallbackFuel (fuel - 1)) env) st) binders) dtb__359) dtb__360) dtb__361) sp))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> (Base_dDiag.v_icInternal "lowerPlainApp expects an application")
)))
# 622 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerAppFallbackFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (f : Core_dTerm.t_Term) (a : Core_dTerm.t_Term) (_urig : Core_dTerm.t_Rig) (sp : Base_dSource.t_Span) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) binders) f)) (fun (pf : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pf with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__368; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__369 } -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) dtb__369) binders) a)) (fun (pa : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pa with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 } -> (if ((env).Lowering_dEnv.f_LwEnv_lwShared).Vuna_dIr_dModel.f_IrShared_irSharedVecFlat then (let nd_uscrut18 = (v_irHeadRtSym dtb__368) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__372) -> (match dtb__372 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__373) -> (match dtb__373 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecFromArray -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 }))
  | Base_dRuntimeSym.C_IrRtContractSym_RtPrimVecToArray -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__370; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 }))
  | _ -> (let app = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy ((((v_appTyFrom env) binders) f) dtb__368)), dtb__368, dtb__370)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_wrapAppLocIfRaises sp) dtb__368) app); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 })))
)
  | _ -> (let app = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy ((((v_appTyFrom env) binders) f) dtb__368)), dtb__368, dtb__370)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_wrapAppLocIfRaises sp) dtb__368) app); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 })))
)
  | _ -> (let app = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy ((((v_appTyFrom env) binders) f) dtb__368)), dtb__368, dtb__370)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_wrapAppLocIfRaises sp) dtb__368) app); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 })))
)) else (let app = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy ((((v_appTyFrom env) binders) f) dtb__368)), dtb__368, dtb__370)) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (((v_wrapAppLocIfRaises sp) dtb__368) app); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__371 }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
# 666 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerInlineArgsFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : t_LwSt) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc4 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__374, dtb__375) -> (match dtb__374 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__376; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__377 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if (Core_dTerm.v_rigIsErased dtb__377) then (Base_dDiag.v_icInternal "erased argument in inlined builtin application") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (mc0 - 1)) mc1) mc2) mc3) dtb__376)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__378; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__379 } -> ((Base_dCommon.v_bind (((((v_lowerInlineArgsFuel (mc0 - 1)) mc1) dtb__379) mc3) dtb__375)) (fun (q : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__378, dtb__380)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__381 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })))
  | _ -> failwith "DT: impossible branch"
))
# 685 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerTermsFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : t_LwSt) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc4 : Core_dTerm.t_Term B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__382, dtb__383) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (mc0 - 1)) mc1) mc2) mc3) dtb__382)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__384; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__385 } -> ((Base_dCommon.v_bind (((((v_lowerTermsFuel (mc0 - 1)) mc1) dtb__385) mc3) dtb__383)) (fun (q : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__386; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__384, dtb__386)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__387 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })))
  | _ -> failwith "DT: impossible branch"
))
# 798 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerConArgsFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : t_LwSt) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc4 : bool B_dData_dList.t_List) (mc5 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc4 with
  | B_dData_dList.C_List__x58__x58_ (dtb__388, dtb__389) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__390, dtb__391) -> (match dtb__390 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__392; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__393 } -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (mc0 - 1)) mc1) mc2) mc3) dtb__392)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__394; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__395 } -> ((Base_dCommon.v_bind ((((((v_lowerConArgsFuel (mc0 - 1)) mc1) dtb__395) mc3) dtb__389) dtb__391)) (fun (q : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__396; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__397 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ((((v_ctorArgIr (((Lowering_dTy.v_annotRunTyOf mc1) mc3) dtb__392)) dtb__388) dtb__394), dtb__396)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__397 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__398, dtb__399) -> (Base_dDiag.v_icInternal "constructor opaque flags shorter than runtime arguments")
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 829 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerConAppFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (match (Core_dNat.v_natTermValue (Core_dTerm.C_Term_TCon (c, args))) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__400) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (dtb__400)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((((v_lowerConAppNonChainFuel (fuel - 1)) env) st) binders) c) args)
  | _ -> failwith "DT: impossible branch"
)))
# 838 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerConAppNonChainFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (c : string) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if (c = Base_dIntrinsics.v_natZeroCtor) then (match (((v_alignCtorArgs c) B_dData_dList.C_List_Nil) args) with
  | Base_dDiag.C_Check_ErrC (dtb__401) -> (Base_dDiag.C_Check_ErrC (dtb__401))
  | Base_dDiag.C_Check_OkC (dtb__402) -> (match dtb__402 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (0)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> (Base_dDiag.v_icInternal "Nat Zero applied to arguments")
)
  | _ -> failwith "DT: impossible branch"
) else (if (c = Base_dIntrinsics.v_natSuccCtor) then (match (((v_alignCtorArgs c) (B_dData_dList.C_List__x58__x58_ (true, B_dData_dList.C_List_Nil))) args) with
  | Base_dDiag.C_Check_ErrC (dtb__403) -> (Base_dDiag.C_Check_ErrC (dtb__403))
  | Base_dDiag.C_Check_OkC (dtb__404) -> ((Base_dCommon.v_bind ((((((v_lowerConArgsFuel (fuel - 1)) env) st) binders) (B_dData_dList.C_List__x58__x58_ (false, B_dData_dList.C_List_Nil))) dtb__404)) (fun (p : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__405; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__406 } -> (match dtb__405 with
  | B_dData_dList.C_List__x58__x58_ (dtb__407, dtb__408) -> (match dtb__408 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy B_dData_dMaybe.C_Maybe_Nothing), (Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntime.v_irRtNatSucc)), dtb__407)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__406 }))
  | _ -> (Base_dDiag.v_icInternal "Nat Succ must have exactly one runtime argument")
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "Nat Succ must have exactly one runtime argument")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (if (c = Base_dIntrinsics.v_finZeroCtor) then (match (((v_alignCtorArgs c) (B_dData_dList.C_List__x58__x58_ (false, B_dData_dList.C_List_Nil))) args) with
  | Base_dDiag.C_Check_ErrC (dtb__409) -> (Base_dDiag.C_Check_ErrC (dtb__409))
  | Base_dDiag.C_Check_OkC (dtb__410) -> (match dtb__410 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrInt (0)); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> (Base_dDiag.v_icInternal "Fin FZero applied to arguments")
)
  | _ -> failwith "DT: impossible branch"
) else (if (c = Base_dIntrinsics.v_finSuccCtor) then (match (((v_alignCtorArgs c) (B_dData_dList.C_List__x58__x58_ (false, (B_dData_dList.C_List__x58__x58_ (true, B_dData_dList.C_List_Nil))))) args) with
  | Base_dDiag.C_Check_ErrC (dtb__411) -> (Base_dDiag.C_Check_ErrC (dtb__411))
  | Base_dDiag.C_Check_OkC (dtb__412) -> ((Base_dCommon.v_bind ((((((v_lowerConArgsFuel (fuel - 1)) env) st) binders) (B_dData_dList.C_List__x58__x58_ (false, B_dData_dList.C_List_Nil))) dtb__412)) (fun (p : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__413; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__414 } -> (match dtb__413 with
  | B_dData_dList.C_List__x58__x58_ (dtb__415, dtb__416) -> (match dtb__416 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrApp ((v_justAppTy B_dData_dMaybe.C_Maybe_Nothing), (Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntime.v_irRtNatSucc)), dtb__415)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__414 }))
  | _ -> (Base_dDiag.v_icInternal "Fin FSucc must have exactly one runtime argument")
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.v_icInternal "Fin FSucc must have exactly one runtime argument")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
) else (let nd_uscrut6 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) c) (env).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__417) -> (match dtb__417 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__418; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__419 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) c) (env).Lowering_dEnv.f_LwEnv_lwOpaques) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("no opaque shape for constructor " ^ c))
  | B_dData_dMaybe.C_Maybe_Just (dtb__420) -> ((Base_dCommon.v_bind (((v_alignCtorArgs c) dtb__419) args)) (fun (runtimeArgs : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((((v_lowerConArgsFuel (fuel - 1)) env) st) binders) ((v_ctorOpaqueKeptFlags dtb__419) dtb__420)) runtimeArgs)) (fun (p : (Vuna_dIr_dModel.t_Ir B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__421; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__422 } -> ((((((v_lowerConAppFinish env) dtb__422) dtb__418) c) args) dtb__421)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("unknown constructor " ^ c))
  | _ -> failwith "DT: impossible branch"
))))))))
# 1063 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerArmBodyFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (bound : t_AltEnvIn) (body : Core_dTerm.t_Term) -> (((((v_lowerTermFuel fuel) env) (v_aeStOf bound)) (v_aeEnvOf bound)) body))
# 1089 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerUnboxedCaseFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (scrut : Core_dTerm.t_Term) (alt : Core_dTerm.t_CaseAlt) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if ((Core_dTerm.v_caseAltName alt) = "") then (Base_dDiag.v_icInternal "unboxed case arm has no constructor") else (let name = (Core_dTerm.v_caseAltName alt) in (let nd_uscrut7 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) (env).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__423) -> (match dtb__423 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__424; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__425 } -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) outer) scrut)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__426; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__427 } -> ((Base_dCommon.v_bind (((((v_altEnvCheckedIn dtb__427) name) outer) (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders alt))) dtb__425)) (fun (bound : t_AltEnvIn) -> ((Base_dCommon.v_bind ((Lowering_dTy.v_ctorKeptFieldTys env) name)) (fun (fieldTys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (let argTys = ((B_dData_dList.v_map (Vuna_dIr_dModel.v_irTySubstVars (Vuna_dIr_dModel.v_irTyDataArgsOf (((Lowering_dTy.v_annotRunTyOf env) outer) scrut)))) fieldTys) in (let typed = ((v_typedPats argTys) (v_aePatsOf bound)) in (let bound2 = ((v_retagAltEnv bound) typed) in ((Base_dCommon.v_bind ((((v_lowerArmBodyFuel (fuel - 1)) env) bound2) (Core_dTerm.v_caseAltBody alt))) (fun (q : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__428; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__429 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (typed, dtb__426, dtb__428)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__429 }))
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("no shape for constructor " ^ name))
  | _ -> failwith "DT: impossible branch"
))))))
# 1136 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerArmFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (scrutTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (alt : Core_dTerm.t_CaseAlt) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if ((Core_dTerm.v_caseAltName alt) = "") then (let bound = (((v_altEnvIn st) outer) (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders alt))) in (let typed = ((v_typedPatsAll scrutTy) (v_aePatsOf bound)) in (let bound2 = ((v_retagAltEnv bound) typed) in ((Base_dCommon.v_bind ((((v_lowerArmBodyFuel (fuel - 1)) env) bound2) (Core_dTerm.v_caseAltBody alt))) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__430; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__431 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = B_dData_dMaybe.C_Maybe_Nothing; Vuna_dIr_dModel.f_IrAlt_irAltBinders = typed; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__430 }; B_dData_dTuple.f_Tuple3_t3_u1 = ((((v_armResultTyOf env) bound2) dtb__430) (Core_dTerm.v_caseAltBody alt)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__431 }))
  | _ -> failwith "DT: impossible branch"
)))))) else (let nd_uscrut6 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Core_dTerm.v_caseAltName alt)) (env).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__432) -> (match dtb__432 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__433; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__434 } -> ((Base_dCommon.v_bind (((((v_altEnvCheckedIn st) (Core_dTerm.v_caseAltName alt)) outer) (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders alt))) dtb__434)) (fun (bound : t_AltEnvIn) -> ((Base_dCommon.v_bind ((Lowering_dTy.v_ctorKeptFieldTys env) (Core_dTerm.v_caseAltName alt))) (fun (fieldTys : Vuna_dIr_dModel.t_IrTy B_dData_dList.t_List) -> (let argTys = ((B_dData_dList.v_map (Vuna_dIr_dModel.v_irTySubstVars (Vuna_dIr_dModel.v_irTyDataArgsOf scrutTy))) fieldTys) in (let typed = ((v_typedPats argTys) (v_aePatsOf bound)) in (let bound2 = ((v_retagAltEnv bound) typed) in ((Base_dCommon.v_bind ((((v_lowerArmBodyFuel (fuel - 1)) env) bound2) (Core_dTerm.v_caseAltBody alt))) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__435; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__436 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__433; B_dData_dTuple.f_Tuple2_t2_u1 = (Core_dTerm.v_caseAltName alt) })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = typed; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__435 }; B_dData_dTuple.f_Tuple3_t3_u1 = ((((v_armResultTyOf env) bound2) dtb__435) (Core_dTerm.v_caseAltBody alt)); B_dData_dTuple.f_Tuple3_t3_u2 = dtb__436 }))
  | _ -> failwith "DT: impossible branch"
))))))))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("unknown constructor " ^ (Core_dTerm.v_caseAltName alt)))
  | _ -> failwith "DT: impossible branch"
)))))
# 1170 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerArmsFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc3 : t_LwSt) (mc4 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc5 : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (match mc5 with
  | B_dData_dList.C_List__x58__x58_ (dtb__437, dtb__438) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind ((((((v_lowerArmFuel (mc0 - 1)) mc1) mc2) mc3) mc4) dtb__437)) (fun (p : (Vuna_dIr_dModel.t_IrAlt, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple3) -> (match p with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__439; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__440; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__441 } -> ((Base_dCommon.v_bind ((((((v_lowerArmsFuel (mc0 - 1)) mc1) mc2) dtb__441) mc4) dtb__438)) (fun (q : (Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__442; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__443; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__444 } -> (let resultTy = (match dtb__440 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__445) -> dtb__440
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__443
  | _ -> failwith "DT: impossible branch"
) in (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__439, dtb__442)); B_dData_dTuple.f_Tuple3_t3_u1 = resultTy; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__444 })))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple3_t3_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple3_t3_u2 = mc3 })))
  | _ -> failwith "DT: impossible branch"
))
# 1233 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerNatAltFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : t_LwSt) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc4 : Core_dTerm.t_CaseAlt B_dData_dMaybe.t_Maybe) -> (match mc4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__446) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (let bound = (((v_altEnvIn mc2) mc3) (Core_dTerm.v_binderPairs (Core_dTerm.v_caseAltBinders dtb__446))) in (let typed = ((v_typedPatsAll (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt))) (v_aePatsOf bound)) in (let bound2 = ((v_retagAltEnv bound) typed) in ((Base_dCommon.v_bind ((((v_lowerArmBodyFuel (mc0 - 1)) mc1) bound2) (Core_dTerm.v_caseAltBody dtb__446))) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__447; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__448 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = B_dData_dMaybe.C_Maybe_Nothing; Vuna_dIr_dModel.f_IrAlt_irAltBinders = typed; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__447 })); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__448 }))
  | _ -> failwith "DT: impossible branch"
)))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 }))
  | _ -> failwith "DT: impossible branch"
))
# 1249 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerNatCaseFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (scrut : Core_dTerm.t_Term) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) outer) scrut)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__449; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__450 } -> (let fresh = (dtb__450).f_LwSt_lwNext in (let st2 = { f_LwSt_lwNext = (fresh + 1); f_LwSt_lwBinder = (dtb__450).f_LwSt_lwBinder } in (let zeroAlt = ((v_firstAltOf ((v_findAltBy Base_dIntrinsics.v_natZeroCtor) alts)) ((v_findAltBy Base_dIntrinsics.v_finZeroCtor) alts)) in (let succAlt = ((v_firstAltOf ((v_findAltBy Base_dIntrinsics.v_natSuccCtor) alts)) ((v_findAltBy Base_dIntrinsics.v_finSuccCtor) alts)) in (let catchAlt = (v_findCatchAllAlt alts) in ((Base_dCommon.v_bind (((((v_lowerNatAltFuel (fuel - 1)) env) st2) outer) zeroAlt)) (fun (pz : (Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pz with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__451; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__452 } -> ((Base_dCommon.v_bind (((((v_lowerNatAltFuel (fuel - 1)) env) dtb__452) outer) succAlt)) (fun (ps : (Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match ps with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__453; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__454 } -> ((Base_dCommon.v_bind (((((v_lowerNatAltFuel (fuel - 1)) env) dtb__454) outer) catchAlt)) (fun (pc : (Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match pc with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__455; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__456 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__449, fresh, dtb__451, dtb__453, dtb__455)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__456 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))))))))
  | _ -> failwith "DT: impossible branch"
)))))
# 1284 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerCaseFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (scrut : Core_dTerm.t_Term) (alts : Core_dTerm.t_CaseAlt B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (if (v_natCaseApplies alts) then ((((((v_lowerNatCaseFuel (fuel - 1)) env) st) outer) scrut) alts) else ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) outer) scrut)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__457; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__458 } -> (let scrutTy = (((Lowering_dTy.v_annotRunTyOf env) outer) scrut) in (match ((v_lowerUnboxedCaseAlt env) alts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__459) -> ((((((v_lowerUnboxedCaseFuel (fuel - 1)) env) dtb__458) outer) scrut) dtb__459)
  | B_dData_dMaybe.C_Maybe_Nothing -> (if (if ((v_isUnboxedScrutTy env) scrutTy) then (v_allCatchAll alts) else false) then ((Base_dCommon.v_bind ((((((v_lowerArmsFuel (fuel - 1)) env) scrutTy) dtb__458) outer) alts)) (fun (q : (Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple3) -> (let nd_uscrut14 = q in (match nd_uscrut14 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__460; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__461; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__462 } -> (match dtb__460 with
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (B_dData_dList.C_List_Nil, dtb__457, (Vuna_dIr_dModel.C_Ir_IrInt (0)))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__462 }))
  | B_dData_dList.C_List__x58__x58_ (dtb__463, dtb__464) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet ((Vuna_dIr_dModel.v_irAltBindersOf dtb__463), dtb__457, (Vuna_dIr_dModel.v_irAltBodyOf dtb__463))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__462 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))) else ((Base_dCommon.v_bind ((((((v_lowerArmsFuel (fuel - 1)) env) scrutTy) dtb__458) outer) alts)) (fun (q : (Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List, Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe, t_LwSt) B_dData_dTuple.t_Tuple3) -> (match q with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__465; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__466; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__467 } -> (if (if ((v_isFlatVecScrutTy env) scrutTy) then true else ((v_flatVecArms env) dtb__465)) then ((Base_dCommon.v_bind (((v_lowerFlatVecCase dtb__457) dtb__465) dtb__466)) (fun (ir : Vuna_dIr_dModel.t_Ir) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__467 })))) else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase ((v_justTy scrutTy), (v_justTy dtb__466), dtb__457, dtb__465)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__467 })))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))))))
# 1397 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerProjAsCaseFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (base : Core_dTerm.t_Term) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (_ui : int) (fi : int) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (let n = (Lowering_dEnv.v_listLength tele) in (let srcIdx = ((n - 1) - fi) in (match ((v_runtimeIndexInPairs srcIdx) tele) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__468) -> (((((v_lowerTermFuel (fuel - 1)) env) st) outer) (Core_dTerm.C_Term_TCase (base, (B_dData_dList.C_List__x58__x58_ ({ Core_dTerm.f_CaseAlt_caseAltName = c; Core_dTerm.f_CaseAlt_caseAltBinders = (Core_dTerm.v_bindersOfPairs ((v_projBindersIn tele) 0)); Core_dTerm.f_CaseAlt_caseAltBody = (Core_dTerm.C_Term_TVar ((v_recordProjVarIn fi), dtb__468, { Base_dSource.f_Span_spanFile = ""; Base_dSource.f_Span_spanStartLine = 0; Base_dSource.f_Span_spanStartCol = 0; Base_dSource.f_Span_spanEndLine = 0; Base_dSource.f_Span_spanEndCol = 0; Base_dSource.f_Span_spanStartOffset = 0; Base_dSource.f_Span_spanEndOffset = 0 })) }, B_dData_dList.C_List_Nil)))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "projection of an erased binder")
  | _ -> failwith "DT: impossible branch"
)))))
# 1450 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerRecordUpdateFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (outer : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (base : Core_dTerm.t_Term) (c : string) (tele : (string, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (fields : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (idxs : int B_dData_dList.t_List) (body : Core_dTerm.t_Term) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else ((Base_dCommon.v_bind (((((v_lowerTermFuel (fuel - 1)) env) st) outer) base)) (fun (p : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__469; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__470 } -> (let baseTy = (((Lowering_dTy.v_annotRunTyOf env) outer) base) in (match body with
  | Core_dTerm.C_Term_TMk (dtb__471, dtb__472) -> ((((((((((v_lowerRecordUpdateArgsFuel (fuel - 1)) env) dtb__470) ((v_recordAltBindersIn tele) outer)) dtb__469) baseTy) c) fields) idxs) dtb__472)
  | Core_dTerm.C_Term_TCon (dtb__473, dtb__474) -> ((((((((((v_lowerRecordUpdateArgsFuel (fuel - 1)) env) dtb__470) ((v_recordAltBindersIn tele) outer)) dtb__469) baseTy) c) fields) idxs) dtb__474)
  | Core_dTerm.C_Term_TVar (dtb__475, dtb__476, dtb__477) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TMeta (dtb__478) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TGlobal (dtb__479) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TType (dtb__480) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TPi (dtb__481, dtb__482, dtb__483, dtb__484, dtb__485) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TLam (dtb__486, dtb__487, dtb__488, dtb__489, dtb__490) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TApp (dtb__491, dtb__492, dtb__493, dtb__494) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TCase (dtb__495, dtb__496) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TProj (dtb__497, dtb__498, dtb__499, dtb__500, dtb__501) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TRecUpd (dtb__502, dtb__503, dtb__504, dtb__505, dtb__506) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TInt (dtb__507) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TNat (dtb__508) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TStr (dtb__509) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TBool (dtb__510) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TIf (dtb__511, dtb__512, dtb__513) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TFloat (dtb__514) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | Core_dTerm.C_Term_TRecord (dtb__515, dtb__516) -> (Base_dDiag.v_icInternal "record update body is not a constructor application")
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
)))))
# 1483 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerRecordUpdateArgsFuel = (fun (fuel : int) (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (baseIr : Vuna_dIr_dModel.t_Ir) (baseTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (c : string) (fields : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (idxs : int B_dData_dList.t_List) (args : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (let nd_uscrut10 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) c) (env).Lowering_dEnv.f_LwEnv_lwCtors) in (match nd_uscrut10 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (match dtb__517 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__518; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__519 } -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) c) (env).Lowering_dEnv.f_LwEnv_lwOpaques) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("no opaque shape for constructor " ^ c))
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> ((Base_dCommon.v_bind (((v_alignCtorArgs c) dtb__519) args)) (fun (runtimeArgs : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((v_lookupRtPositionsIn fields) idxs)) (fun (positions : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((((((((v_lowerUpdFieldsFuel (fuel - 1)) env) st) binders) fields) ((v_ctorOpaqueKeptFlags dtb__519) dtb__520)) positions) runtimeArgs)) (fun (q : ((string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__521; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd (baseIr, c, dtb__521, (v_justTy baseTy))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__522 }))
  | _ -> failwith "DT: impossible branch"
)))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("no shape for constructor " ^ c))
  | _ -> failwith "DT: impossible branch"
))))
# 1506 "Vuna/Compiler/Lowering/Program.vuna"
and v_lowerUpdFieldsFuel = (fun (mc0 : int) (mc1 : Lowering_dEnv.t_LwEnv) (mc2 : t_LwSt) (mc3 : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (mc4 : (int, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc5 : bool B_dData_dList.t_List) (mc6 : (int, int) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc7 : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc6 with
  | B_dData_dList.C_List__x58__x58_ (dtb__523, dtb__524) -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (match (((v_nthOpqArgIn (B_dData_dTuple_dOps.v_secondOf dtb__523)) mc5) mc7) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "record update position out of range")
  | B_dData_dMaybe.C_Maybe_Just (dtb__525) -> ((Base_dCommon.v_bind (((((v_lowerTermFuel (mc0 - 1)) mc1) mc2) mc3) dtb__525)) (fun (q : (Vuna_dIr_dModel.t_Ir, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__526; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__527 } -> ((Base_dCommon.v_bind ((((((((v_lowerUpdFieldsFuel (mc0 - 1)) mc1) dtb__527) mc3) mc4) mc5) dtb__524) mc7)) (fun (r : ((string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match r with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__528; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__529 } -> (match ((v_lookupRtLabelIn (B_dData_dTuple_dOps.v_firstOf dtb__523)) mc4) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__530; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__526 }, dtb__528)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__529 }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal "record update position has no runtime field")
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dList.C_List_Nil -> (if (mc0 <= 0) then (Base_dDiag.v_icFuel "ir-lower") else (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })))
  | _ -> failwith "DT: impossible branch"
))

# 77 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerTerm = (fun (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (binders : Vuna_dIr_dModel.t_IrBinder B_dData_dList.t_List) (t : Core_dTerm.t_Term) -> (((((v_lowerTermFuel (v_lowerBudgetFor (Core_dTerm.v_termSize t))) env) st) binders) t))

# 331 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerDefBodyTerm = (fun (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (body : Core_dTerm.t_Term) (defTy : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (let nd_uscrut4 = (v_collectLamChainIn body) in (match nd_uscrut4 with
  | { f_LamChainIn_lamChainBinders = dtb__531; f_LamChainIn_lamChainBody = dtb__532; f_LamChainIn_lamChainResultTy = dtb__533 } -> (match dtb__531 with
  | B_dData_dList.C_List_Nil -> ((((v_lowerTerm env) st) B_dData_dList.C_List_Nil) body)
  | _ -> (match defTy with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_lowerTerm env) st) B_dData_dList.C_List_Nil) body)
  | B_dData_dMaybe.C_Maybe_Just (dtb__534) -> (match ((v_sigArrowTys 256) dtb__534) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_lowerTerm env) st) B_dData_dList.C_List_Nil) body)
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (if ((Lowering_dEnv.v_listLength dtb__535) = (v_countRuntimeParams dtb__531)) then ((((((((v_lowerLamChainFuel (v_lowerBudgetFor (Core_dTerm.v_termSize body))) env) st) B_dData_dList.C_List_Nil) dtb__535) dtb__531) dtb__532) dtb__533) else ((((v_lowerTerm env) st) B_dData_dList.C_List_Nil) body))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> failwith "DT: impossible branch"
)))

# 1534 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_runtimeArityIn = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TLam (dtb__536, dtb__537, dtb__538, dtb__539, dtb__540) -> (if (Core_dTerm.v_rigIsErased dtb__537) then (v_runtimeArityIn dtb__540) else (1 + (v_runtimeArityIn dtb__540)))
  | _ -> 0
))

# 1539 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_recursiveValueAllowedIn = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCon (dtb__541, dtb__542) -> true
  | Core_dTerm.C_Term_TLam (dtb__543, dtb__544, dtb__545, dtb__546, dtb__547) -> (if (Core_dTerm.v_rigIsErased dtb__544) then (v_recursiveValueAllowedIn dtb__547) else true)
  | _ -> false
))

# 1546 "Vuna/Compiler/Lowering/Program.vuna"
let v_initGuardOf = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : bool) (mc2 : string) (mc3 : Core_dTerm.t_Term) -> (if mc1 then false else (if (if (if ((mc0).Lowering_dEnv.f_LwEnv_lwUnit = "Main") then (mc2 = "main") else false) then ((v_runtimeArityIn mc3) = 0) else false) then true else false)))

# 1599 "Vuna/Compiler/Lowering/Program.vuna"
let v_externBasicIr = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__548) -> (match dtb__548 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__549, dtb__550) -> (if (Base_dIntrinsics.v_isFfiScalarName dtb__549) then (match (Lowering_dTy.v_reprTyIr dtb__549) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (Base_dDiag.C_Check_OkC (dtb__551))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.v_icInternal ("extern type has no runtime representation: " ^ dtb__549))
  | _ -> failwith "DT: impossible branch"
) else (Base_dDiag.v_icInternal ("extern type is not basic: " ^ dtb__549)))
  | _ -> (Base_dDiag.v_icInternal "extern type is not a global type")
)
  | _ -> (Base_dDiag.v_icInternal "extern type is not basic")
))

# 1593 "Vuna/Compiler/Lowering/Program.vuna"
let v_externDomIr = (fun (mc0 : Core_dTerm.t_Value) -> (match mc0 with
  | Core_dTerm.C_Value_VNeutral (dtb__552) -> (match dtb__552 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__553, dtb__554) -> (if (dtb__553 = "Array") then (match dtb__554 with
  | B_dData_dList.C_List__x58__x58_ (dtb__555, dtb__556) -> (match dtb__556 with
  | B_dData_dList.C_List_Nil -> ((Base_dCommon.v_bind (v_externBasicIr dtb__555)) (fun (e : Vuna_dIr_dModel.t_IrTy) -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_IrTy_IrTyArray (e))))))
  | _ -> (Base_dDiag.v_icInternal "extern Array needs one type argument")
)
  | _ -> (Base_dDiag.v_icInternal "extern Array needs one type argument")
) else (if (dtb__553 = "Array") then (Base_dDiag.v_icInternal "extern Array needs one type argument") else (v_externBasicIr mc0)))
  | _ -> (v_externBasicIr mc0)
)
  | _ -> (v_externBasicIr mc0)
))

# 1581 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_externTyIr = (fun (mc0 : int) (mc1 : int) (mc2 : Core_dTerm.t_Value) -> (match mc2 with
  | Core_dTerm.C_Value_VPi (dtb__557, dtb__558, dtb__559, dtb__560, dtb__561) -> (if (mc0 <= 0) then (Base_dDiag.v_icInternal "extern type is too deep") else (if dtb__558 then (Base_dDiag.v_icInternal "extern has an implicit parameter") else ((Base_dCommon.v_bind (v_externDomIr dtb__560)) (fun (domIr : Vuna_dIr_dModel.t_IrTy) -> ((Base_dCommon.v_bind (((v_externTyIr (mc0 - 1)) (mc1 + 1)) ((Core_dEval.v_applyClosure dtb__561) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NVar (dtb__557, mc1, B_dData_dList.C_List_Nil))))))) (fun (resIr : Vuna_dIr_dModel.t_IrTy) -> (Base_dDiag.C_Check_OkC ((Vuna_dIr_dModel.C_IrTy_IrTyFun (domIr, resIr))))))))))
  | _ -> (if (mc0 <= 0) then (Base_dDiag.v_icInternal "extern type is too deep") else (v_externDomIr mc2))
))

# 1578 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerExternTy = (fun (ty : Core_dTerm.t_Term) -> (((v_externTyIr 64) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) ty)))

# 1555 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerDef = (fun (env : Lowering_dEnv.t_LwEnv) (st : t_LwSt) (d : Elab_dTypes.t_DtDef) -> (match (Elab_dTypes.v_dtDefExtern d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> (match (v_lowerExternTy (Elab_dTypes.v_dtDefType d)) with
  | Base_dDiag.C_Check_ErrC (dtb__563) -> (Base_dDiag.C_Check_ErrC ((((Base_dDiag.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) dtb__563)))
  | Base_dDiag.C_Check_OkC (dtb__564) -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrExternDef ((Elab_dTypes.v_dtDefName d), dtb__564, dtb__562, (Elab_dTypes.v_dtDefSpan d))); B_dData_dTuple.f_Tuple2_t2_u1 = st }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (Elab_dTypes.v_dtDefBody d) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__565) -> (let defTy = (B_dData_dMaybe.C_Maybe_Just ((((((Lowering_dTy.v_renderPiTy B_dData_dList.C_List_Nil) (env).Lowering_dEnv.f_LwEnv_lwTyParams) (env).Lowering_dEnv.f_LwEnv_lwDataTbl) 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) (Elab_dTypes.v_dtDefType d))))) in (let nd_uscrut7 = ((((v_lowerDefBodyTerm env) st) dtb__565) defTy) in (match nd_uscrut7 with
  | Base_dDiag.C_Check_OkC (dtb__566) -> (match dtb__566 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__567; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__568 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef ((Elab_dTypes.v_dtDefName d), (v_runtimeArityIn dtb__565), ((Lowering_dEnv.v_factsDepsOf env) (Elab_dTypes.v_dtDefName d)), defTy, dtb__567, (v_recursiveValueAllowedIn dtb__565), ((((v_initGuardOf env) false) (Elab_dTypes.v_dtDefName d)) dtb__565), (Elab_dTypes.v_dtDefSpan d))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__568 }))
  | _ -> failwith "DT: impossible branch"
)
  | Base_dDiag.C_Check_ErrC (dtb__569) -> (Base_dDiag.C_Check_ErrC ((((Base_dDiag.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) dtb__569)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiag.C_Check_ErrC ((((Base_dDiag.v_withContext (Elab_dTypes.v_dtDefSpan d)) (Elab_dTypes.v_dtDefName d)) (((((Base_dDiag.v_diagNoLoc Base_dDiag.C_Severity_SevError) Base_dDiag.C_Phase_PhInternal) Base_dDiag.C_Category_CatInternal) "IC_AxiomRuntime") "axiom reached runtime code generation (partition must erase it)"))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1610 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_lowerDefs = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : t_LwSt) (mc2 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__570, dtb__571) -> ((Base_dCommon.v_bind (((v_lowerDef mc0) mc1) dtb__570)) (fun (p : (Vuna_dIr_dModel.t_IrDef, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__572; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__573 } -> ((Base_dCommon.v_bind (((v_lowerDefs mc0) dtb__573) dtb__571)) (fun (q : (Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__574; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__575 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ (dtb__572, dtb__574)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__575 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))

# 1629 "Vuna/Compiler/Lowering/Program.vuna"
let v_nameKey = (fun (raw : string) (encoded : string) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Base_dSource.v_prefixOfName raw); B_dData_dTuple.f_Tuple2_t2_u1 = encoded })

# 1635 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_checkNoDupOcamlNamesGo = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (mc2 : (string, bool) B_dContainer_dHashMap.t_HashMap) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__576, dtb__577) -> (match dtb__576 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__578; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__579 } -> (let key = (String.concat "" [dtb__578; "\t"; dtb__579]) in (if ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) mc2) then (Base_dDiag.v_icInternal (String.concat "" ["OCaml name collision among "; mc0; "s in module `"; dtb__578; "`: `"; dtb__579; "`"])) else (((v_checkNoDupOcamlNamesGo mc0) dtb__577) (((((B_dContainer_dHashMap.v_insert B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) key) true) mc2))))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 1632 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkNoDupOcamlNames = (fun (kind : string) (keys : (string, string) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (((v_checkNoDupOcamlNamesGo kind) keys) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) B_dData_dList.C_List_Nil)))

# 1645 "Vuna/Compiler/Lowering/Program.vuna"
let v_ensureUniqueOcamlNamesIn = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let runtime = (Lowering_dEnv.v_rtDatasOf datas) in (let unboxed = (Elab_dRepresentation.v_unboxedFamilySet runtime) in (let valueKeys = ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtDef) -> ((v_nameKey (Elab_dTypes.v_dtDefName d)) (Vuna_dTarget_dOcaml_dDecl.v_valueName (Elab_dTypes.v_dtDefName d))))) defs) in (let typeKeys = ((B_dData_dList.v_map (fun (d : Elab_dTypes.t_DtData) -> ((v_nameKey (Elab_dTypes.v_dtDataName d)) (Vuna_dTarget_dOcaml_dDecl.v_typeName (Elab_dTypes.v_dtDataName d))))) runtime) in (let ctorKeys = ((B_dData_dList.v_concatMap (fun (d : Elab_dTypes.t_DtData) -> (if ((B_dData_dList.v_memName (Elab_dTypes.v_dtDataName d)) unboxed) then B_dData_dList.C_List_Nil else ((B_dData_dList.v_map (fun (c : Elab_dTypes.t_DtCtor) -> ((v_nameKey (Elab_dTypes.v_dtCtorFamily c)) ((Vuna_dTarget_dOcaml_dDecl.v_ctorOcamlName (Elab_dTypes.v_dtCtorFamily c)) (Elab_dTypes.v_dtCtorName c))))) (Elab_dTypes.v_dtDataCtors d))))) runtime) in ((Base_dCommon.v_bind ((v_checkNoDupOcamlNames "value") valueKeys)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_checkNoDupOcamlNames "type") typeKeys)) (fun (_u : int) -> ((v_checkNoDupOcamlNames "constructor") ctorKeys)))))))))))

# 1662 "Vuna/Compiler/Lowering/Program.vuna"
let v_prepareProgram = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let table = (Lowering_dChecks.v_defTable defs) in (let familyNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) datas) in (let axiomNames = (Lowering_dChecks.v_axiomNamesOf defs) in (match ((Lowering_dChecks.v_partitionDefs table) defs) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__580; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__581 } -> (let runtimeNames = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) dtb__580) in (let familyTypeNames = ((B_dData_dList.v_filter (fun (n : string) -> (B_dData_dBool.v_not ((B_dData_dList.v_memName n) runtimeNames)))) familyNames) in (let allTypeNames = ((B_dData_dList.v_append dtb__581) familyTypeNames) in ((Base_dCommon.v_bind ((Lowering_dChecks.v_checkNoAxiomRuntime axiomNames) dtb__580)) (fun (_u : int) -> ((Base_dCommon.v_bind (Lowering_dChecks.v_checkAllDefScopes defs)) (fun (_u : int) -> ((Base_dCommon.v_bind ((v_ensureUniqueOcamlNamesIn datas) dtb__580)) (fun (_u : int) -> ((Base_dCommon.v_bind ((Lowering_dChecks.v_checkAllErasure (B_dContainer_dHashMap.v_ofNames allTypeNames)) dtb__580)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (dtb__580)))))))))))))
  | _ -> failwith "DT: impossible branch"
)))))

# 1704 "Vuna/Compiler/Lowering/Program.vuna"
let v_tblLookup = (fun (tbl : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap) (name : string) -> ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) name) tbl))

# 1707 "Vuna/Compiler/Lowering/Program.vuna"
let v_recOkOfTbl = (fun (tbl : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_tblLookup tbl) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (match (Elab_dTypes.v_dtDefBody dtb__582) with
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (v_recursiveValueAllowedIn dtb__583)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1716 "Vuna/Compiler/Lowering/Program.vuna"
let v_spanOfTbl = (fun (tbl : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap) (name : string) -> (match ((v_tblLookup tbl) name) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (Elab_dTypes.v_dtDefSpan dtb__584)
  | _ -> failwith "DT: impossible branch"
))

# 1745 "Vuna/Compiler/Lowering/Program.vuna"
let[@tail_mod_cons] rec v_mapMaybeDef = (fun (mc0 : (string, Elab_dTypes.t_DtDef) B_dContainer_dHashMap.t_HashMap) (mc1 : string B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__585, dtb__586) -> (match ((v_tblLookup mc0) dtb__585) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_mapMaybeDef mc0) dtb__586)
  | B_dData_dMaybe.C_Maybe_Just (dtb__587) -> (B_dData_dList.C_List__x58__x58_ (dtb__587, ((v_mapMaybeDef mc0) dtb__586)))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1722 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_appendGroups = (fun (mc0 : Lowering_dEnv.t_LwEnv) (mc1 : t_LwSt) (mc2 : (bool, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (match mc2 with
  | B_dData_dList.C_List__x58__x58_ (dtb__588, dtb__589) -> (let isRec = (B_dData_dTuple_dOps.v_firstOf dtb__588) in (let members = (B_dData_dTuple_dOps.v_secondOf dtb__588) in (let defs = ((v_mapMaybeDef (mc0).Lowering_dEnv.f_LwEnv_lwDefTbl) members) in ((Base_dCommon.v_bind (((v_lowerDefs mc0) mc1) defs)) (fun (p : (Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match p with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__590; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__591 } -> ((Base_dCommon.v_bind (Vuna_dIr_dAnalysis.v_checkUniqueDefNames dtb__590)) (fun (_u : int) -> ((Base_dCommon.v_bind (((v_appendGroups mc0) dtb__591) dtb__589)) (fun (q : ((bool, Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__592; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__593 } -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = isRec; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__590 }, dtb__592)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__593 }))
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))))))
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC ({ B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dList.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }))
  | _ -> failwith "DT: impossible branch"
))

# 1795 "Vuna/Compiler/Lowering/Program.vuna"
let v_bridgingIntrinsicNames = ((B_dData_dList.v_map Base_dIntrinsics.v_intrinsicName) ((B_dData_dList.v_filter (fun (i : Base_dIntrinsics.t_Intrinsic) -> (Vuna_dIr_dRuntime.v_irRtBridgesList (Vuna_dIr_dSym.C_IrRtSym_RtC ((Base_dIntrinsics.v_intrinsicSym i)))))) Base_dIntrinsics.v_allIntrinsics))

# 1808 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_checkListBridgeDefs = (fun (mc0 : (string, bool) B_dContainer_dHashMap.t_HashMap) (mc1 : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__594, dtb__595) -> (match (Elab_dTypes.v_dtDefBody dtb__594) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_checkListBridgeDefs mc0) dtb__595)
  | B_dData_dMaybe.C_Maybe_Just (dtb__596) -> (match (((Lowering_dChecks.v_termDepsInto mc0) B_dData_dList.C_List_Nil) dtb__596) with
  | B_dData_dList.C_List_Nil -> ((v_checkListBridgeDefs mc0) dtb__595)
  | B_dData_dList.C_List__x58__x58_ (dtb__597, dtb__598) -> ((((Base_dDiagnostics_dCg.v_cgErrDefAt (Elab_dTypes.v_dtDefSpan dtb__594)) (Elab_dTypes.v_dtDefName dtb__594)) (Base_dDiagnostics_dCg.C_CgErr_ListBridgeRequired (dtb__597))) (((dtp_arrayInsertAt [||]) 0) dtb__597))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dList.C_List_Nil -> (Base_dDiag.C_Check_OkC (0))
  | _ -> failwith "DT: impossible branch"
))

# 1801 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkListBridgeGuard = (fun (env : Lowering_dEnv.t_LwEnv) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (if (env).Lowering_dEnv.f_LwEnv_lwHasListFamily then (Base_dDiag.C_Check_OkC (0)) else ((v_checkListBridgeDefs (B_dContainer_dHashMap.v_ofNames v_bridgingIntrinsicNames)) defs)))

# 1820 "Vuna/Compiler/Lowering/Program.vuna"
let rec v_ivarBound = (fun (mc0 : string B_dData_dList.t_List) (mc1 : Base_dIntrinsics.t_IType) -> (match mc1 with
  | Base_dIntrinsics.C_IType_IPiNat (dtb__599, dtb__600) -> ((v_ivarBound (B_dData_dList.C_List__x58__x58_ (dtb__599, mc0))) dtb__600)
  | Base_dIntrinsics.C_IType_IPi (dtb__601, dtb__602) -> ((v_ivarBound (B_dData_dList.C_List__x58__x58_ (dtb__601, mc0))) dtb__602)
  | Base_dIntrinsics.C_IType_IVar (dtb__603) -> ((B_dData_dList.v_memName dtb__603) mc0)
  | Base_dIntrinsics.C_IType_IFun1 (dtb__604, dtb__605) -> (if ((v_ivarBound mc0) dtb__604) then ((v_ivarBound mc0) dtb__605) else false)
  | Base_dIntrinsics.C_IType_IFun (dtb__606, dtb__607) -> (if ((v_ivarBound mc0) dtb__606) then ((v_ivarBound mc0) dtb__607) else false)
  | Base_dIntrinsics.C_IType_IEffHost (dtb__608) -> ((v_ivarBound mc0) dtb__608)
  | Base_dIntrinsics.C_IType_IEff (dtb__609) -> ((v_ivarBound mc0) dtb__609)
  | Base_dIntrinsics.C_IType_IAtomic -> true
  | Base_dIntrinsics.C_IType_ICondvar -> true
  | Base_dIntrinsics.C_IType_IMutex -> true
  | Base_dIntrinsics.C_IType_IThread (dtb__610) -> ((v_ivarBound mc0) dtb__610)
  | Base_dIntrinsics.C_IType_IMBuffer -> true
  | Base_dIntrinsics.C_IType_IMDynArray (dtb__611) -> ((v_ivarBound mc0) dtb__611)
  | Base_dIntrinsics.C_IType_IMArray (dtb__612) -> ((v_ivarBound mc0) dtb__612)
  | Base_dIntrinsics.C_IType_ICell (dtb__613) -> ((v_ivarBound mc0) dtb__613)
  | Base_dIntrinsics.C_IType_IVec (dtb__614, dtb__615) -> (if ((v_ivarBound mc0) dtb__614) then ((v_ivarBound mc0) dtb__615) else false)
  | Base_dIntrinsics.C_IType_IArray (dtb__616) -> ((v_ivarBound mc0) dtb__616)
  | Base_dIntrinsics.C_IType_IList (dtb__617) -> ((v_ivarBound mc0) dtb__617)
  | Base_dIntrinsics.C_IType_IGlobal (dtb__618) -> true
  | Base_dIntrinsics.C_IType_IFloat -> true
  | Base_dIntrinsics.C_IType_INat -> true
  | Base_dIntrinsics.C_IType_IBool -> true
  | Base_dIntrinsics.C_IType_IStr -> true
  | Base_dIntrinsics.C_IType_IInt -> true
  | Base_dIntrinsics.C_IType_ITy -> true
  | _ -> failwith "DT: impossible branch"
))

# 1847 "Vuna/Compiler/Lowering/Program.vuna"
let v_intrinsicWithUnboundIvar = (fun (is : Base_dIntrinsics.t_Intrinsic B_dData_dList.t_List) -> ((B_dData_dList.v_map Base_dIntrinsics.v_intrinsicName) ((B_dData_dList.v_filter (fun (i : Base_dIntrinsics.t_Intrinsic) -> (B_dData_dBool.v_not ((v_ivarBound B_dData_dList.C_List_Nil) (Base_dIntrinsics.v_intrinsicSignature i))))) is)))

# 1873 "Vuna/Compiler/Lowering/Program.vuna"
let v_firstOfList = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__619, dtb__620) -> dtb__619
  | B_dData_dList.C_List_Nil -> ""
  | _ -> failwith "DT: impossible branch"
))

# 1856 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkRuntimeContract = (let intrinsicNames = ((B_dData_dList.v_map Base_dIntrinsics.v_intrinsicName) Base_dIntrinsics.v_allIntrinsics) in (let contractNames = Vuna_dIr_dRuntime.v_irRtNames in (let badIvars = (v_intrinsicWithUnboundIvar Base_dIntrinsics.v_allIntrinsics) in (let extrasInContract = ((B_dData_dList.v_filter (fun (n : string) -> (if ((B_dData_dList.v_memName n) intrinsicNames) then false else (if ((B_dData_dList.v_memName n) Vuna_dIr_dRuntime.v_irRtSyntheticNames) then false else true)))) contractNames) in (if ((Lowering_dEnv.v_listLength badIvars) > 0) then (Base_dDiag.v_icInternal (String.concat "" ["intrinsic `"; (v_firstOfList badIvars); "` has an unbound type variable in its signature"])) else (if ((Lowering_dEnv.v_listLength extrasInContract) > 0) then (Base_dDiag.v_icInternal (String.concat "" ["runtime contract declares symbol with no producer `"; (v_firstOfList extrasInContract); "`"])) else (Base_dDiag.C_Check_OkC (0))))))))

# 1756 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkProgramOf = (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dCommon.v_bind ((v_prepareProgram (env).Lowering_dEnv.f_LwEnv_lwDatas) (env).Lowering_dEnv.f_LwEnv_lwOrigDefs)) (fun (_u : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> v_checkRuntimeContract)))

# 1927 "Vuna/Compiler/Lowering/Program.vuna"
let v_adjOfDef = (fun (env : Lowering_dEnv.t_LwEnv) (d : Elab_dTypes.t_DtDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = ((Lowering_dEnv.v_factsDepsOf env) (Elab_dTypes.v_dtDefName d)) })

# 1685 "Vuna/Compiler/Lowering/Program.vuna"
let v_groupDefs = (fun (env : Lowering_dEnv.t_LwEnv) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let adj = ((B_dData_dList.v_map (v_adjOfDef env)) defs) in (let names = ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs) in (let tbl = (Lowering_dEnv.v_defTblOf defs) in ((Base_dCommon.v_bind ((((Vuna_dIr_dAnalysis.v_assembleGroupNames adj) names) (v_recOkOfTbl tbl)) (v_spanOfTbl tbl))) (fun (groups : (bool, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_appendGroups env) { f_LwSt_lwNext = 0; f_LwSt_lwBinder = 1 }) groups)) (fun (q : ((bool, Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List, t_LwSt) B_dData_dTuple.t_Tuple2) -> (match q with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__621; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__622 } -> (Base_dDiag.C_Check_OkC (dtb__621))
  | _ -> failwith "DT: impossible branch"
)))))))))

# 1785 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkRecursiveValueGuard = (fun (env : Lowering_dEnv.t_LwEnv) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let tbl = (Lowering_dEnv.v_defTblOf defs) in ((Base_dCommon.v_bind ((((Vuna_dIr_dAnalysis.v_assembleGroupNames ((B_dData_dList.v_map (v_adjOfDef env)) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) (v_recOkOfTbl tbl)) (v_spanOfTbl tbl))) (fun (_u : (bool, string B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (Base_dDiag.C_Check_OkC (0))))))

# 1930 "Vuna/Compiler/Lowering/Program.vuna"
let v_groupOfPair = (fun (mc0 : (bool, Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__623; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__624 } -> { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = dtb__623; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = dtb__624 }
  | _ -> failwith "DT: impossible branch"
))

# 1953 "Vuna/Compiler/Lowering/Program.vuna"
let v_partitionRuntimeDefs = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (match ((Lowering_dChecks.v_partitionDefs (Lowering_dChecks.v_defTable defs)) defs) with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__625; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__626 } -> dtb__625
  | _ -> failwith "DT: impossible branch"
))

# 1769 "Vuna/Compiler/Lowering/Program.vuna"
let v_checkProgramCodegenOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.env") (fun (_u : int) -> ((((Lowering_dEnv.v_mkLwEnv datas) defs) globals) "")))) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.prepare") (fun (_u : int) -> (v_checkProgramOf env)))) (fun (_u : int) -> (let runtime = (v_partitionRuntimeDefs (env).Lowering_dEnv.f_LwEnv_lwDefs) in ((Base_dCommon.v_bind ((v_checkRecursiveValueGuard env) runtime)) (fun (_u : int) -> ((v_checkListBridgeGuard env) runtime)))))))))

# 1911 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerUnitPrepared = (fun (env : Lowering_dEnv.t_LwEnv) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let datas = (env).Lowering_dEnv.f_LwEnv_lwDatas in (let runtime = (v_partitionRuntimeDefs defs) in ((Base_dCommon.v_bind ((v_groupDefs env) runtime)) (fun (groups : (bool, Vuna_dIr_dModel.t_IrDef B_dData_dList.t_List) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((((Lowering_dTy.v_tyDeclsOf (env).Lowering_dEnv.f_LwEnv_lwDataTbl) (env).Lowering_dEnv.f_LwEnv_lwTyParams) (env).Lowering_dEnv.f_LwEnv_lwUnboxedInfo) datas) unitDatas)) (fun (decls : Vuna_dIr_dModel.t_IrTyDecl B_dData_dList.t_List) -> (let groups2 = ((B_dData_dList.v_map v_groupOfPair) groups) in (let hasList = ((Lowering_dEnv.v_hasDataNamed Base_dIntrinsics.v_listFamilyName) unitDatas) in (Base_dDiag.C_Check_OkC ((Vuna_dIr_dDispatch.v_dispatchIdsUnit { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = decls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = groups2; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = hasList; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (Lowering_dTy.v_tyDeclRefs decls); Vuna_dIr_dModel.f_IrUnit_irUnitEntry = B_dData_dMaybe.C_Maybe_Nothing }))))))))))))

# 1888 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerUnitCheckedFrom = (fun (env : Lowering_dEnv.t_LwEnv) (unitDatas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_lowerUnitPrepared env) unitDatas) defs)) (fun (u : Vuna_dIr_dModel.t_IrUnit) -> (let _u = (if ((dtp_log_on 2) "Vuna.Compiler.Lowering.Program") then (((dtp_log_emit 2) "Vuna.Compiler.Lowering.Program") "cg-unit-validate-start") else 0) in ((Base_dCommon.v_bind ((Vuna_dIr_dValidate.v_validateUnit (Lowering_dEnv.v_lwEnvShared env)) u)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (u))))))))

# 1900 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerUnitAfterChecks = (fun (env : Lowering_dEnv.t_LwEnv) (defNames : string B_dData_dList.t_List) (dataNames : string B_dData_dList.t_List) -> (let defNameTbl = (B_dContainer_dHashMap.v_ofNames defNames) in (let defs = ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtDef) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDefName d)) defNameTbl))) (env).Lowering_dEnv.f_LwEnv_lwDefs) in (let dataNameTbl = (B_dContainer_dHashMap.v_ofNames dataNames) in (let unitDatas = ((B_dData_dList.v_filter (fun (d : Elab_dTypes.t_DtData) -> ((((B_dContainer_dHashMap.v_member B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) (Elab_dTypes.v_dtDataName d)) dataNameTbl))) (env).Lowering_dEnv.f_LwEnv_lwDatas) in (((v_lowerUnitPrepared env) unitDatas) defs))))))

# 1880 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerUnitOf = (fun (env : Lowering_dEnv.t_LwEnv) (defNames : string B_dData_dList.t_List) (dataNames : string B_dData_dList.t_List) -> ((Base_dCommon.v_bind (v_checkProgramOf env)) (fun (_u : int) -> (((v_lowerUnitAfterChecks env) defNames) dataNames))))

# 1938 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerProgramOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.env") (fun (_u : int) -> ((((Lowering_dEnv.v_mkLwEnv datas) defs) globals) "")))) (fun (env : Lowering_dEnv.t_LwEnv) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.prepare") (fun (_u : int) -> (v_checkProgramOf env)))) (fun (_u : int) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.unit") (fun (_u : int) -> (((v_lowerUnitAfterChecks env) ((B_dData_dList.v_map Elab_dTypes.v_dtDefName) defs)) ((B_dData_dList.v_map Elab_dTypes.v_dtDataName) datas))))) (fun (unitIr : Vuna_dIr_dModel.t_IrUnit) -> ((Base_dCommon.v_bind ((Base_dObs.v_obsCheck "vuna.codegen.entry") (fun (_u : int) -> (Lowering_dEntry.v_lowerEntryOf (env).Lowering_dEnv.f_LwEnv_lwDefs)))) (fun (entry : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (Base_dDiag.C_Check_OkC ({ Vuna_dIr_dModel.f_IrProgram_irProgShared = (Lowering_dEnv.v_lwEnvShared env); Vuna_dIr_dModel.f_IrProgram_irProgUnit = { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitGroups; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = (unitIr).Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = entry } })))))))))))

# 1945 "Vuna/Compiler/Lowering/Program.vuna"
let v_lowerProgramCheckedOf = (fun (datas : Elab_dTypes.t_DtData B_dData_dList.t_List) (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) (globals : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> ((Base_dCommon.v_bind (((v_lowerProgramOf datas) defs) globals)) (fun (program : Vuna_dIr_dModel.t_IrProgram) -> ((Base_dCommon.v_bind (Vuna_dIr_dValidate.v_validateProgram program)) (fun (_u : int) -> (Base_dDiag.C_Check_OkC (program)))))))

# 51 "Vuna/Compiler/Lowering/Program.vuna"
let v_lwNext = (fun (p : t_LwSt) -> (match p with
  | { f_LwSt_lwNext = dtb__627; f_LwSt_lwBinder = dtb__628 } -> dtb__627
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Compiler/Lowering/Program.vuna"
let v_lwBinder = (fun (p : t_LwSt) -> (match p with
  | { f_LwSt_lwNext = dtb__629; f_LwSt_lwBinder = dtb__630 } -> dtb__630
  | _ -> failwith "DT: impossible branch"
))

# 267 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamParamName = (fun (p : t_LamParam) -> (match p with
  | { f_LamParam_lamParamName = dtb__631; f_LamParam_lamParamRig = dtb__632; f_LamParam_lamParamTy = dtb__633 } -> dtb__631
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamParamRig = (fun (p : t_LamParam) -> (match p with
  | { f_LamParam_lamParamName = dtb__634; f_LamParam_lamParamRig = dtb__635; f_LamParam_lamParamTy = dtb__636 } -> dtb__635
  | _ -> failwith "DT: impossible branch"
))

# 269 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamParamTy = (fun (p : t_LamParam) -> (match p with
  | { f_LamParam_lamParamName = dtb__637; f_LamParam_lamParamRig = dtb__638; f_LamParam_lamParamTy = dtb__639 } -> dtb__639
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamChainBinders = (fun (p : t_LamChainIn) -> (match p with
  | { f_LamChainIn_lamChainBinders = dtb__640; f_LamChainIn_lamChainBody = dtb__641; f_LamChainIn_lamChainResultTy = dtb__642 } -> dtb__640
  | _ -> failwith "DT: impossible branch"
))

# 273 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamChainBody = (fun (p : t_LamChainIn) -> (match p with
  | { f_LamChainIn_lamChainBinders = dtb__643; f_LamChainIn_lamChainBody = dtb__644; f_LamChainIn_lamChainResultTy = dtb__645 } -> dtb__644
  | _ -> failwith "DT: impossible branch"
))

# 274 "Vuna/Compiler/Lowering/Program.vuna"
let v_lamChainResultTy = (fun (p : t_LamChainIn) -> (match p with
  | { f_LamChainIn_lamChainBinders = dtb__646; f_LamChainIn_lamChainBody = dtb__647; f_LamChainIn_lamChainResultTy = dtb__648 } -> dtb__648
  | _ -> failwith "DT: impossible branch"
))

# 939 "Vuna/Compiler/Lowering/Program.vuna"
let v_aeEnv = (fun (p : t_AltEnvIn) -> (match p with
  | { f_AltEnvIn_aeEnv = dtb__649; f_AltEnvIn_aePats = dtb__650; f_AltEnvIn_aeSt = dtb__651 } -> dtb__649
  | _ -> failwith "DT: impossible branch"
))

# 940 "Vuna/Compiler/Lowering/Program.vuna"
let v_aePats = (fun (p : t_AltEnvIn) -> (match p with
  | { f_AltEnvIn_aeEnv = dtb__652; f_AltEnvIn_aePats = dtb__653; f_AltEnvIn_aeSt = dtb__654 } -> dtb__653
  | _ -> failwith "DT: impossible branch"
))

# 941 "Vuna/Compiler/Lowering/Program.vuna"
let v_aeSt = (fun (p : t_AltEnvIn) -> (match p with
  | { f_AltEnvIn_aeEnv = dtb__655; f_AltEnvIn_aePats = dtb__656; f_AltEnvIn_aeSt = dtb__657 } -> dtb__657
  | _ -> failwith "DT: impossible branch"
))

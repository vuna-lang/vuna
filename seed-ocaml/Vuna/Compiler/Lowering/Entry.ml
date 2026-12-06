open Vuna_runtime
# 25 "Vuna/Compiler/Lowering/Entry.vuna"
let v_actionResultTyIn = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__0, dtb__1, dtb__2, dtb__3) -> (match dtb__0 with
  | Core_dTerm.C_Term_TApp (dtb__4, dtb__5, dtb__6, dtb__7) -> (match dtb__4 with
  | Core_dTerm.C_Term_TGlobal (dtb__8) -> (if (dtb__8 = Base_dIntrinsics.v_effTypeName) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = "eff"; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 33 "Vuna/Compiler/Lowering/Entry.vuna"
let v_unwrapNamedTerm = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__9, dtb__10, dtb__11, dtb__12) -> (match dtb__9 with
  | Core_dTerm.C_Term_TApp (dtb__13, dtb__14, dtb__15, dtb__16) -> (match dtb__13 with
  | Core_dTerm.C_Term_TGlobal (dtb__17) -> (if (dtb__17 = Base_dIntrinsics.v_effNamedName) then dtb__10 else mc0)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
))

# 48 "Vuna/Compiler/Lowering/Entry.vuna"
let v_tagOf = (fun (label : (Core_dTerm.t_Term, Core_dTerm.t_Rig) B_dData_dTuple.t_Tuple2) (rest : string B_dData_dList.t_List) -> (match (v_unwrapNamedTerm (B_dData_dTuple_dOps.v_firstOf label)) with
  | Core_dTerm.C_Term_TGlobal (dtb__18) -> (if (Base_dIntrinsics.v_isBuiltinEffectTag dtb__18) then (B_dData_dList.C_List__x58__x58_ (dtb__18, rest)) else rest)
  | _ -> rest
))

# 38 "Vuna/Compiler/Lowering/Entry.vuna"
let rec v_collectBuiltinRowTags = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TCon (dtb__19, dtb__20) -> (if (dtb__19 = Base_dIntrinsics.v_effRowConsCtor) then (let nd_uscrut3 = dtb__20 in (match nd_uscrut3 with
  | B_dData_dList.C_List__x58__x58_ (dtb__21, dtb__22) -> (match dtb__22 with
  | B_dData_dList.C_List__x58__x58_ (dtb__23, dtb__24) -> ((v_tagOf dtb__21) (v_collectBuiltinRowTags (B_dData_dTuple_dOps.v_firstOf dtb__23)))
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
))

# 54 "Vuna/Compiler/Lowering/Entry.vuna"
let v_mainRowTags = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__25, dtb__26, dtb__27, dtb__28) -> (match dtb__25 with
  | Core_dTerm.C_Term_TApp (dtb__29, dtb__30, dtb__31, dtb__32) -> (match dtb__29 with
  | Core_dTerm.C_Term_TGlobal (dtb__33) -> (if (dtb__33 = Base_dIntrinsics.v_effTypeName) then (v_collectBuiltinRowTags ((Core_dEval.v_quote 0) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) dtb__30))) else B_dData_dList.C_List_Nil)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
)
  | _ -> B_dData_dList.C_List_Nil
))

# 79 "Vuna/Compiler/Lowering/Entry.vuna"
let v_mainShowRtIr = (fun (g : string) -> (if (g = Base_dIntrinsics.v_intTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntimeContract.v_irRtShowInt)))) else (if (g = Base_dIntrinsics.v_natTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntimeContract.v_irRtShowNat)))) else (if (g = Base_dIntrinsics.v_strTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntimeContract.v_irRtShowStr)))) else (if (g = Base_dIntrinsics.v_floatTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntimeContract.v_irRtShowFloat)))) else (if (g = Base_dIntrinsics.v_boolTypeName) then (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrRt (Vuna_dIr_dRuntimeContract.v_irRtShowBool)))) else B_dData_dMaybe.C_Maybe_Nothing))))))

# 73 "Vuna/Compiler/Lowering/Entry.vuna"
let v_mainShowForNameIr = (fun (g : string) -> (match (v_mainShowRtIr g) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__34) -> dtb__34
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrGlobal (Base_dIntrinsics.v_mainShowDefName))
  | _ -> failwith "DT: impossible branch"
))

# 64 "Vuna/Compiler/Lowering/Entry.vuna"
let v_mainShowIr = (fun (defTbl : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) (tyTerm : Core_dTerm.t_Term) -> (match ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uString) B_dData_dString.v_Eq_u3a1097edcb32d251_uString) defTbl)) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval B_dData_dList.C_List_Nil) tyTerm)) with
  | Core_dTerm.C_Value_VNeutral (dtb__35) -> (let nd_uscrut3 = dtb__35 in (match nd_uscrut3 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__36, dtb__37) -> (match dtb__37 with
  | B_dData_dList.C_List_Nil -> (v_mainShowForNameIr dtb__36)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (Base_dIntrinsics.v_mainShowDefName))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (Base_dIntrinsics.v_mainShowDefName))
))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrGlobal (Base_dIntrinsics.v_mainShowDefName))
))

# 113 "Vuna/Compiler/Lowering/Entry.vuna"
let v_mainRunNameOf = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List_Nil -> Base_dIntrinsics.v_effRunName
  | _ -> Base_dIntrinsics.v_effMainRunName
))

# 118 "Vuna/Compiler/Lowering/Entry.vuna"
let rec v_filterMapRunHost = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__38, dtb__39) -> (let host = (Base_dIntrinsics.v_builtinEffectImplOf dtb__38) in (if (host = "") then (v_filterMapRunHost dtb__39) else (B_dData_dList.C_List__x58__x58_ (host, (v_filterMapRunHost dtb__39)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 127 "Vuna/Compiler/Lowering/Entry.vuna"
let rec v_filterMapErrorRunHost = (fun (mc0 : string B_dData_dList.t_List) -> (match mc0 with
  | B_dData_dList.C_List__x58__x58_ (dtb__40, dtb__41) -> (let host = (Base_dIntrinsics.v_builtinEffectErrorRunHostOf dtb__40) in (if (host = "") then (v_filterMapErrorRunHost dtb__41) else (B_dData_dList.C_List__x58__x58_ (host, (v_filterMapErrorRunHost dtb__41)))))
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 92 "Vuna/Compiler/Lowering/Entry.vuna"
let v_lowerEntryOf = (fun (defs : Elab_dTypes.t_DtDef B_dData_dList.t_List) -> (let defTbl = (Lowering_dChecks.v_defTable defs) in (match ((Lowering_dChecks.v_findDtDef "main") defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC (B_dData_dMaybe.C_Maybe_Nothing))
  | B_dData_dMaybe.C_Maybe_Just (dtb__42) -> (match (v_actionResultTyIn (Elab_dTypes.v_dtDefType dtb__42)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__43) -> (let innerTy = (B_dData_dTuple_dOps.v_secondOf dtb__43) in (let tags = (v_mainRowTags (Elab_dTypes.v_dtDefType dtb__42)) in (let handlers = ((B_dData_dList.v_append (v_filterMapRunHost tags)) (v_filterMapErrorRunHost tags)) in (let runName = (v_mainRunNameOf tags) in (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrEntry_irEntryShow = ((v_mainShowIr defTbl) innerTy); Vuna_dIr_dModel.f_IrEntry_irEntryMain = "main"; Vuna_dIr_dModel.f_IrEntry_irEntryIsAction = true; Vuna_dIr_dModel.f_IrEntry_irEntryRunMain = (B_dData_dMaybe.C_Maybe_Just (runName)); Vuna_dIr_dModel.f_IrEntry_irEntryHandlers = handlers; Vuna_dIr_dModel.f_IrEntry_irEntryRowTags = tags }))))))))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ((B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrEntry_irEntryShow = ((v_mainShowIr defTbl) (Elab_dTypes.v_dtDefType dtb__42)); Vuna_dIr_dModel.f_IrEntry_irEntryMain = "main"; Vuna_dIr_dModel.f_IrEntry_irEntryIsAction = false; Vuna_dIr_dModel.f_IrEntry_irEntryRunMain = B_dData_dMaybe.C_Maybe_Nothing; Vuna_dIr_dModel.f_IrEntry_irEntryHandlers = B_dData_dList.C_List_Nil; Vuna_dIr_dModel.f_IrEntry_irEntryRowTags = B_dData_dList.C_List_Nil }))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

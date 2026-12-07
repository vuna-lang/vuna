open Vuna_runtime
type t_MainInfo = { f_MainInfo_miKind : string; f_MainInfo_miHostTags : string Vuna_dCore.t_List }

# 29 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_mainKindNames = (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_intTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = "Int" }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_natTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = "Nat" }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_strTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = "String" }, (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = Base_dIntrinsics.v_boolTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = "Bool" }, Vuna_dCore.C_List_Nil))))))))

# 39 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let rec v_lookupMainKind = (fun (mc0 : string) (mc1 : (string, string) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) -> (match mc1 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__0) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__0))) else ((v_lookupMainKind mc0) dtb__1))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 33 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_mainKindForName = (fun (g : string) -> (match ((v_lookupMainKind g) v_mainKindNames) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__2) -> (Base_dDiagnostic.C_Check_OkC (dtb__2))
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dDiagnostic.C_Check_OkC ("Other"))
  | _ -> failwith "DT: impossible branch"
))

# 50 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_mainInfoForName = (fun (g : string) -> (match (v_mainKindForName g) with
  | Base_dDiagnostic.C_Check_ErrC (dtb__3) -> (Base_dDiagnostic.C_Check_ErrC (dtb__3))
  | Base_dDiagnostic.C_Check_OkC (dtb__4) -> (Base_dDiagnostic.C_Check_OkC ({ f_MainInfo_miKind = dtb__4; f_MainInfo_miHostTags = Vuna_dCore.C_List_Nil }))
  | _ -> failwith "DT: impossible branch"
))

# 76 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_isPureTestKind = (fun (kind : string) -> (if (if (if (kind = "String") then true else (kind = "Int")) then true else (kind = "Nat")) then true else (kind = "Bool")))

# 135 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_stuckText = (fun (v : Core_dTerm.t_Value) -> (let s = ((Core_dEval.v_showValueAt 6) v) in (if ((String.length s) > 300) then ((((B_dData_dString.v_substring 0) 300) s) ^ "\226\128\166") else s)))

# 126 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_interpMainShow = (fun (table : (string, Core_dTerm.t_Term) B_dData_dTuple.t_Tuple2 Vuna_dCore.t_List) (sols : Core_dTerm.t_Sols) (mainVal : Core_dTerm.t_Value) -> (match ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) table)) sols) Core_dEval.v_normalizeFuelBound) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal (Base_dIntrinsics.v_mainShowDefName, (Vuna_dCore.C_List__x58__x58_ (mainVal, Vuna_dCore.C_List_Nil))))))) with
  | Core_dTerm.C_Value_VStr (dtb__5) -> (Base_dDiagnostic.C_Check_OkC (dtb__5))
  | _ -> ((Base_dErrorCatalog_dCodegen.v_cgErr1 (Base_dErrorCatalog_dCodegen.C_CgError_MainNotValue (""))) (v_stuckText mainVal))
))

# 142 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_mainActionKind = (fun (mc0 : Core_dTerm.t_Term) -> (match mc0 with
  | Core_dTerm.C_Term_TApp (dtb__6, dtb__7, dtb__8, dtb__9) -> (match dtb__6 with
  | Core_dTerm.C_Term_TApp (dtb__10, dtb__11, dtb__12, dtb__13) -> (match dtb__10 with
  | Core_dTerm.C_Term_TGlobal (dtb__14) -> (if (dtb__14 = Base_dIntrinsics.v_effTypeName) then "Eff" else "")
  | _ -> ""
)
  | _ -> ""
)
  | _ -> ""
))

# 149 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let rec v_findMainDef = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__15, dtb__16) -> (if ((Elab_dTypes.v_dtDefName dtb__15) = "main") then (B_dData_dMaybe.C_Maybe_Just (dtb__15)) else (v_findMainDef dtb__16))
  | Vuna_dCore.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 154 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let[@tail_mod_cons] rec v_defTableOf = (fun (mc0 : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match mc0 with
  | Vuna_dCore.C_List__x58__x58_ (dtb__17, dtb__18) -> (match (Elab_dTypes.v_dtDefBody dtb__17) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__19) -> (Vuna_dCore.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Elab_dTypes.v_dtDefName dtb__17); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__19 }, (v_defTableOf dtb__18)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_defTableOf dtb__18)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dCore.C_List_Nil -> Vuna_dCore.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 57 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_mainInfoOfDefs = (fun (entry : string) (defs : Elab_dTypes.t_DtDef Vuna_dCore.t_List) -> (match (v_findMainDef defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Base_dErrorCatalog_dCodegen.v_cgErr0At { Base_dLoc.f_Span_spanFile = entry; Base_dLoc.f_Span_spanStartLine = 1; Base_dLoc.f_Span_spanStartCol = 1; Base_dLoc.f_Span_spanEndLine = 1; Base_dLoc.f_Span_spanEndCol = 1; Base_dLoc.f_Span_spanStartOffset = 0; Base_dLoc.f_Span_spanEndOffset = 0 }) Base_dErrorCatalog_dCodegen.C_CgError_NoMain)
  | B_dData_dMaybe.C_Maybe_Just (dtb__20) -> (if ((v_mainActionKind (Elab_dTypes.v_dtDefType dtb__20)) = "Eff") then (Base_dDiagnostic.C_Check_OkC ({ f_MainInfo_miKind = "Eff"; f_MainInfo_miHostTags = (Lowering_dEntry.v_mainRowTags (Elab_dTypes.v_dtDefType dtb__20)) })) else (match ((((Core_dEval.v_force (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) (v_defTableOf defs))) Core_dTerm.v_solsEmpty) Core_dTerm.v_defaultFuel) ((Core_dEval.v_eval Vuna_dCore.C_List_Nil) (Elab_dTypes.v_dtDefType dtb__20))) with
  | Core_dTerm.C_Value_VNeutral (dtb__21) -> (match dtb__21 with
  | Core_dTerm.C_Neutral_NGlobal (dtb__22, dtb__23) -> (match dtb__23 with
  | Vuna_dCore.C_List_Nil -> (v_mainInfoForName dtb__22)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = Vuna_dCore.C_List_Nil }))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = Vuna_dCore.C_List_Nil }))
)
  | _ -> (Base_dDiagnostic.C_Check_OkC ({ f_MainInfo_miKind = "Other"; f_MainInfo_miHostTags = Vuna_dCore.C_List_Nil }))
))
  | _ -> failwith "DT: impossible branch"
))

# 90 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_evalDtMainCore = (fun (program : Elab_dTypes.t_DtProgram) -> (match (v_findMainDef (Elab_dTypes.v_dtProgDefs program)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_NoMain)
  | B_dData_dMaybe.C_Maybe_Just (dtb__24) -> (let table = (v_defTableOf (Elab_dTypes.v_dtProgDefs program)) in (let sols = Core_dTerm.v_solsEmpty in (let mainVal = ((((Core_dEval.v_normalize (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uVuna_x36_46_x36_Core_x36_46_x36_String) B_dData_dString.v_Eq_u3c6ddbeb1f03c880_uVuna_x36_46_x36_Core_x36_46_x36_String) table)) sols) Core_dEval.v_normalizeFuelBound) (Core_dTerm.C_Value_VNeutral ((Core_dTerm.C_Neutral_NGlobal ("main", Vuna_dCore.C_List_Nil))))) in (if (Vuna_dCore.v_not ((v_mainActionKind (Elab_dTypes.v_dtDefType dtb__24)) = "")) then (Base_dErrorCatalog_dCodegen.v_cgErr0 Base_dErrorCatalog_dCodegen.C_CgError_InterpCannotExecuteEffects) else (match mainVal with
  | Core_dTerm.C_Value_VInt (dtb__25) -> (Base_dDiagnostic.C_Check_OkC ((string_of_int dtb__25)))
  | Core_dTerm.C_Value_VNat (dtb__26) -> (Base_dDiagnostic.C_Check_OkC ((string_of_int dtb__26)))
  | Core_dTerm.C_Value_VStr (dtb__27) -> (Base_dDiagnostic.C_Check_OkC ((Core_dEval.v_showValue mainVal)))
  | Core_dTerm.C_Value_VBool (dtb__28) -> (Base_dDiagnostic.C_Check_OkC ((Core_dEval.v_showValue mainVal)))
  | Core_dTerm.C_Value_VFloat (dtb__29) -> (Base_dDiagnostic.C_Check_OkC ((Core_dEval.v_showFloatOf dtb__29)))
  | Core_dTerm.C_Value_VCon (dtb__30, dtb__31) -> (match (Core_dEval.v_natValueToInt mainVal) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__32) -> (Base_dDiagnostic.C_Check_OkC ((string_of_int dtb__32)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_interpMainShow table) sols) mainVal)
  | _ -> failwith "DT: impossible branch"
)
  | Core_dTerm.C_Value_VType (dtb__33) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VPi (dtb__34, dtb__35, dtb__36, dtb__37, dtb__38) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VLam (dtb__39, dtb__40, dtb__41) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VNeutral (dtb__42) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VMeta (dtb__43, dtb__44) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VApp (dtb__45, dtb__46) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VCase (dtb__47, dtb__48) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VProj (dtb__49, dtb__50, dtb__51, dtb__52, dtb__53) -> (((v_interpMainShow table) sols) mainVal)
  | Core_dTerm.C_Value_VIf (dtb__54, dtb__55, dtb__56) -> (((v_interpMainShow table) sols) mainVal)
  | _ -> failwith "DT: impossible branch"
)))))
  | _ -> failwith "DT: impossible branch"
))

# 83 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_evalDtMain = (fun (program : Elab_dTypes.t_DtProgram) -> (v_evalDtMainCore program))

# 46 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_miKind = (fun (p : t_MainInfo) -> (match p with
  | { f_MainInfo_miKind = dtb__57; f_MainInfo_miHostTags = dtb__58 } -> dtb__57
  | _ -> failwith "DT: impossible branch"
))

# 47 "Vuna/Compiler/Driver/Dt/Interp.vuna"
let v_miHostTags = (fun (p : t_MainInfo) -> (match p with
  | { f_MainInfo_miKind = dtb__59; f_MainInfo_miHostTags = dtb__60 } -> dtb__60
  | _ -> failwith "DT: impossible branch"
))

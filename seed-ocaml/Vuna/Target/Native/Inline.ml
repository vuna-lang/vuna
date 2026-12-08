open Vuna_runtime
type t_Inl = { f_Inl_inlUsed : int; f_Inl_inlCount : int; f_Inl_inlRec : string Core.t_List; f_Inl_inlNext : int; f_Inl_inlOut : Vuna_dIr_dModel.t_IrDef Core.t_List; f_Inl_inlDefs : (string, Vuna_dIr_dModel.t_IrDef) B_dContainer_dHashMap.t_HashMap; f_Inl_inlArity : (string, int) B_dContainer_dHashMap.t_HashMap; f_Inl_inlOk : (string, bool) B_dContainer_dHashMap.t_HashMap; f_Inl_inlNodes : int; f_Inl_inlHits : int; f_Inl_inlFuel : int }
and t_TInl = { f_TInl_tiUsed : int; f_TInl_tiChanged : bool; f_TInl_tiOut : Vuna_dIr_dModel.t_IrDef Core.t_List }
and t_LsrPlan = { f_LsrPlan_lsrName : string; f_LsrPlan_lsrArity : int; f_LsrPlan_lsrIdx : int; f_LsrPlan_lsrId : int; f_LsrPlan_lsrK : int }

# 41 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineSize = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocInlineSize

# 47 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineBudget = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocInlineBudget

# 107 "app/Vuna/Target/Native/Inline.vuna"
let v_rwFuelOf = (fun (body : Vuna_dIr_dModel.t_Ir) -> (32 + (16 * (Vuna_dIr_dModel.v_irSize body))))

# 261 "app/Vuna/Target/Native/Inline.vuna"
let rec v_splitIfArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (match dtb__0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__2, dtb__3, dtb__4) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple5_t5_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__2; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__3; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__4; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__1 }))
  | _ -> (let nd_uscrut4 = (v_splitIfArgs dtb__1) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (match dtb__5 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__6; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__7; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__8; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__9; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__10 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple5_t5_u0 = (Core.C_List__x58__x58_ (dtb__0, dtb__6)); B_dData_dTuple.f_Tuple5_t5_u1 = dtb__7; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__8; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__9; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__10 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 275 "app/Vuna/Target/Native/Inline.vuna"
let rec v_irSizeList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> ((Vuna_dIr_dModel.v_irSize dtb__11) + (v_irSizeList dtb__12))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 272 "app/Vuna/Target/Native/Inline.vuna"
let v_smallOtherArgs = (fun (pre : Vuna_dIr_dModel.t_Ir Core.t_List) (post : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((v_irSizeList pre) + (v_irSizeList post)) <= 16))

# 289 "app/Vuna/Target/Native/Inline.vuna"
let rec v_splitAt = (fun (n : int) xs -> (if (n <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = xs } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (let p = ((v_splitAt (n - 1)) dtb__14) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__13, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
)))

# 395 "app/Vuna/Target/Native/Inline.vuna"
let rec v_hasLam = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> (v_hasLam dtb__19)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__20) -> (v_anyHasLam dtb__20)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__21, dtb__22, dtb__23, dtb__24, dtb__25) -> (if (if (if (v_hasLam dtb__21) then true else (v_anyHasLamAltM dtb__23)) then true else (v_anyHasLamAltM dtb__24)) then true else (v_anyHasLamAltM dtb__25))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__26, dtb__27, dtb__28, dtb__29) -> (if (v_hasLam dtb__28) then true else (v_anyHasLamAlts dtb__29))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__30, dtb__31, dtb__32) -> (if (if (v_hasLam dtb__30) then true else (v_hasLam dtb__31)) then true else (v_hasLam dtb__32))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__33) -> (v_hasLam dtb__33)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__34, dtb__35, dtb__36) -> (if (v_hasLam dtb__35) then true else (v_hasLam dtb__36))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__37, dtb__38, dtb__39) -> (if (v_hasLam dtb__38) then true else (v_hasLam dtb__39))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__40, dtb__41, dtb__42) -> (v_hasLam dtb__42)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__43, dtb__44) -> (v_anyHasLam dtb__44)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__45, dtb__46, dtb__47, dtb__48) -> (if (v_hasLam dtb__45) then true else (v_anyHasLamFields dtb__47))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__49, dtb__50, dtb__51, dtb__52) -> (v_hasLam dtb__49)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__53, dtb__54, dtb__55, dtb__56) -> (v_anyHasLam dtb__56)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__57, dtb__58, dtb__59) -> true
  | _ -> false
))
# 412 "app/Vuna/Target/Native/Inline.vuna"
and v_anyHasLam = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__60, dtb__61) -> (if (v_hasLam dtb__60) then true else (v_anyHasLam dtb__61))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 416 "app/Vuna/Target/Native/Inline.vuna"
and v_anyHasLamFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__62, dtb__63) -> (if (v_hasLam (B_dData_dTuple_dOps.v_secondOf dtb__62)) then true else (v_anyHasLamFields dtb__63))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 420 "app/Vuna/Target/Native/Inline.vuna"
and v_anyHasLamAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__64, dtb__65) -> (if (v_hasLam (dtb__64).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyHasLamAlts dtb__65))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 424 "app/Vuna/Target/Native/Inline.vuna"
and v_anyHasLamAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__66) -> (v_hasLam (dtb__66).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 458 "app/Vuna/Target/Native/Inline.vuna"
let rec v_appHeadGlobal = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__67) -> (B_dData_dMaybe.C_Maybe_Just (dtb__67))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__68, dtb__69, dtb__70) -> (v_appHeadGlobal dtb__69)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 463 "app/Vuna/Target/Native/Inline.vuna"
let rec v_appArgCount = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__71, dtb__72, dtb__73) -> (1 + (v_appArgCount dtb__72))
  | _ -> 0
))

# 468 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_appArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__74, dtb__75, dtb__76) -> (Core.C_List__x58__x58_ (dtb__76, (v_appArgs dtb__75)))
  | _ -> Core.C_List_Nil
))

# 472 "app/Vuna/Target/Native/Inline.vuna"
let v_defRuntimeArity = (fun (tbl : (string, int) B_dContainer_dHashMap.t_HashMap) (n : string) -> (match ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) n) tbl) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__77) -> (if (dtb__77 >= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__77)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 485 "app/Vuna/Target/Native/Inline.vuna"
let v_scalarArgSyms = (Core.C_List__x58__x58_ ("+", (Core.C_List__x58__x58_ ("-", (Core.C_List__x58__x58_ ("*", (Core.C_List__x58__x58_ ("bitAnd", (Core.C_List__x58__x58_ ("bitOr", (Core.C_List__x58__x58_ ("bitXor", (Core.C_List__x58__x58_ ("bitNot", (Core.C_List__x58__x58_ ("bitShl", (Core.C_List__x58__x58_ ("bitShr", (Core.C_List__x58__x58_ ("bi_eq_int", (Core.C_List__x58__x58_ ("bi_neq_int", (Core.C_List__x58__x58_ ("bi_lt_int", (Core.C_List__x58__x58_ ("bi_le_int", (Core.C_List__x58__x58_ ("bi_gt_int", (Core.C_List__x58__x58_ ("bi_ge_int", (Core.C_List__x58__x58_ ("bi_eq_bool", (Core.C_List__x58__x58_ ("bi_neq_bool", (Core.C_List__x58__x58_ ("bi_lt_bool", (Core.C_List__x58__x58_ ("bi_le_bool", (Core.C_List__x58__x58_ ("bi_gt_bool", (Core.C_List__x58__x58_ ("bi_ge_bool", (Core.C_List__x58__x58_ ("natAdd", (Core.C_List__x58__x58_ ("natSub", (Core.C_List__x58__x58_ ("natMul", (Core.C_List__x58__x58_ ("natToInt", (Core.C_List__x58__x58_ ("natFromInt", Core.C_List_Nil))))))))))))))))))))))))))))))))))))))))))))))))))))

# 516 "app/Vuna/Target/Native/Inline.vuna"
let v_isDivLike = (fun (mc0 : string) -> (if (mc0 = "/") then true else (if (mc0 = "%") then true else (if (mc0 = "mod") then true else false))))

# 522 "app/Vuna/Target/Native/Inline.vuna"
let v_divisorSafe = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (match dtb__79 with
  | Core.C_List__x58__x58_ (dtb__80, dtb__81) -> (match dtb__80 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__82) -> (match dtb__81 with
  | Core.C_List_Nil -> (dtb__82 <> 0)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
))

# 528 "app/Vuna/Target/Native/Inline.vuna"
let v_scalarInlineSize = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocScalarInlineSize

# 549 "app/Vuna/Target/Native/Inline.vuna"
let rec v_countBinderUses = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> ((v_countBinderUses mc0) dtb__87)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__88) -> ((v_sumUses mc0) dtb__88)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__89) -> ((v_countBinderUses mc0) dtb__89)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__90, dtb__91, dtb__92) -> ((v_countBinderUses mc0) dtb__92)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__93, dtb__94) -> ((v_sumUses mc0) dtb__94)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__95, dtb__96, dtb__97, dtb__98) -> (((v_countBinderUses mc0) dtb__95) + ((v_sumFieldUses mc0) dtb__97))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__99, dtb__100, dtb__101, dtb__102) -> ((v_countBinderUses mc0) dtb__99)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__103, dtb__104, dtb__105, dtb__106) -> ((v_sumUses mc0) dtb__106)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__107, dtb__108, dtb__109, dtb__110, dtb__111) -> (((v_countBinderUses mc0) dtb__107) + ((((v_altUse mc0) dtb__109) + ((v_altUse mc0) dtb__110)) + ((v_altUse mc0) dtb__111)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__112, dtb__113, dtb__114, dtb__115) -> (((v_countBinderUses mc0) dtb__114) + ((v_sumAltUses mc0) dtb__115))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__116, dtb__117, dtb__118) -> ((((v_countBinderUses mc0) dtb__116) + ((v_countBinderUses mc0) dtb__117)) + ((v_countBinderUses mc0) dtb__118))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__119, dtb__120, dtb__121) -> (((v_countBinderUses mc0) dtb__120) + ((v_countBinderUses mc0) dtb__121))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__122, dtb__123, dtb__124) -> (((v_countBinderUses mc0) dtb__123) + ((v_countBinderUses mc0) dtb__124))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__125, dtb__126, dtb__127) -> ((v_countBinderUses mc0) dtb__127)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__128) -> (if ((dtb__128).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then 1 else 0)
  | _ -> 0
))
# 568 "app/Vuna/Target/Native/Inline.vuna"
and v_sumUses = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__129, dtb__130) -> (((v_countBinderUses mc0) dtb__129) + ((v_sumUses mc0) dtb__130))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 572 "app/Vuna/Target/Native/Inline.vuna"
and v_sumAltUses = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__131, dtb__132) -> (((v_countBinderUses mc0) (dtb__131).Vuna_dIr_dModel.f_IrAlt_irAltBody) + ((v_sumAltUses mc0) dtb__132))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 576 "app/Vuna/Target/Native/Inline.vuna"
and v_altUse = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__133) -> ((v_countBinderUses mc0) (dtb__133).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))
# 580 "app/Vuna/Target/Native/Inline.vuna"
and v_sumFieldUses = (fun (mc0 : int) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__134, dtb__135) -> (((v_countBinderUses mc0) (B_dData_dTuple_dOps.v_secondOf dtb__134)) + ((v_sumFieldUses mc0) dtb__135))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 584 "app/Vuna/Target/Native/Inline.vuna"
let v_trivialArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__136) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__137) -> true
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__138) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__139) -> true
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__140) -> true
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__141) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__142) -> true
  | _ -> false
))

# 626 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_wrapInlineLets = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__143, dtb__144) -> (Vuna_dIr_dModel.C_Ir_IrLet ((Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf dtb__143), Core.C_List_Nil)), (B_dData_dTuple_dOps.v_secondOf dtb__143), ((v_wrapInlineLets dtb__144) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 630 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_pairBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__145, dtb__146) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__147, dtb__148) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__145).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 }, ((v_pairBinders dtb__146) dtb__148)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 674 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lookupId = (fun (mc0 : int) (mc1 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__149, dtb__150) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__149) = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf dtb__149))) else ((v_lookupId mc0) dtb__150))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 638 "app/Vuna/Target/Native/Inline.vuna"
let rec v_inlineBody = (fun (mc0 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__151, dtb__152, dtb__153, dtb__154, dtb__155) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__151, dtb__152, dtb__153, dtb__154, ((v_inlineBody mc0) dtb__155)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__156) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (v_inlineBody mc0)) dtb__156)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__157) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_inlineBody mc0) dtb__157)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__158, dtb__159, dtb__160) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__158, dtb__159, ((v_inlineBody mc0) dtb__160)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__161, dtb__162) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__161, ((B_dData_dList.v_map (v_inlineBody mc0)) dtb__162)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__163, dtb__164, dtb__165, dtb__166) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_inlineBody mc0) dtb__163), dtb__164, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_inlineBody mc0) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__165), dtb__166))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__167, dtb__168, dtb__169, dtb__170) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_inlineBody mc0) dtb__167), dtb__168, dtb__169, dtb__170))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__171, dtb__172, dtb__173, dtb__174) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__171, dtb__172, dtb__173, ((B_dData_dList.v_map (v_inlineBody mc0)) dtb__174)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__175, dtb__176, dtb__177, dtb__178, dtb__179) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_inlineBody mc0) dtb__175), dtb__176, ((v_inlineAltM mc0) dtb__177), ((v_inlineAltM mc0) dtb__178), ((v_inlineAltM mc0) dtb__179)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__180, dtb__181, dtb__182, dtb__183) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__180, dtb__181, ((v_inlineBody mc0) dtb__182), ((B_dData_dList.v_map (v_inlineAlt mc0)) dtb__183)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__184, dtb__185, dtb__186) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_inlineBody mc0) dtb__184), ((v_inlineBody mc0) dtb__185), ((v_inlineBody mc0) dtb__186)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__187, dtb__188, dtb__189) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__187, ((v_inlineBody mc0) dtb__188), ((v_inlineBody mc0) dtb__189)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__190, dtb__191, dtb__192) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__190, ((v_inlineBody mc0) dtb__191), ((v_inlineBody mc0) dtb__192)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__193, dtb__194, dtb__195) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__193, dtb__194, ((v_inlineBody mc0) dtb__195)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__196) -> (match ((v_lookupId (dtb__196).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__197) -> dtb__197
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrVar (dtb__196))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> mc1
))
# 667 "app/Vuna/Target/Native/Inline.vuna"
and v_inlineAlt = (fun (reps : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_inlineBody reps) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 670 "app/Vuna/Target/Native/Inline.vuna"
and v_inlineAltM = (fun (mc0 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__198) -> (B_dData_dMaybe.C_Maybe_Just (((v_inlineAlt mc0) dtb__198)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 681 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_runtimeBindersOf = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__199, dtb__200) -> (if (dtb__199).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_runtimeBindersOf dtb__200) else (Core.C_List__x58__x58_ (dtb__199, (v_runtimeBindersOf dtb__200))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 84 "app/Vuna/Target/Native/Inline.vuna"
let v_runtimeArityOfDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__201, dtb__202, dtb__203, dtb__204, dtb__205, dtb__206, dtb__207, dtb__208) -> (match dtb__205 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__209, dtb__210, dtb__211) -> (B_dData_dList.v_length (v_runtimeBindersOf dtb__209))
  | _ -> (0 - 1)
)
  | _ -> failwith "DT: impossible branch"
))

# 479 "app/Vuna/Target/Native/Inline.vuna"
let v_arityTblOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_runtimeArityOfDef d) })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)))

# 686 "app/Vuna/Target/Native/Inline.vuna"
let rec v_findDef = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__212, dtb__213) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__212) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__212)) else ((v_findDef mc0) dtb__213))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 690 "app/Vuna/Target/Native/Inline.vuna"
let rec v_memInt = (fun (mc0 : int) (mc1 : int Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__214, dtb__215) -> (if (mc0 = dtb__214) then true else ((v_memInt mc0) dtb__215))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 694 "app/Vuna/Target/Native/Inline.vuna"
let rec v_memStr = (fun (mc0 : string) (mc1 : string Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__216, dtb__217) -> (if (mc0 = dtb__216) then true else ((v_memStr mc0) dtb__217))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 535 "app/Vuna/Target/Native/Inline.vuna"
let rec v_scalarOnly = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__218) -> (v_scalarOnly dtb__218)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__219, dtb__220, dtb__221) -> (v_scalarOnly dtb__221)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__222, dtb__223) -> (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__222)) v_scalarArgSyms) then (v_allScalar dtb__223) else false)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__224) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__225) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__226) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__227) -> true
  | _ -> false
))
# 545 "app/Vuna/Target/Native/Inline.vuna"
and v_allScalar = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__228, dtb__229) -> (if (v_scalarOnly dtb__228) then (v_allScalar dtb__229) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 431 "app/Vuna/Target/Native/Inline.vuna"
let rec v_allInlinableArg = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__230, dtb__231) -> (if ((v_inlinableArg mc0) dtb__230) then ((v_allInlinableArg mc0) dtb__231) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 435 "app/Vuna/Target/Native/Inline.vuna"
and v_inlinableArg = (fun (mc0 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__232, dtb__233, dtb__234, dtb__235) -> ((v_allInlinableArg mc0) dtb__235)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__236, dtb__237, dtb__238) -> (if (v_scalarOnly dtb__238) then ((Vuna_dIr_dModel.v_irSize dtb__238) <= v_scalarInlineSize) else false)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__239, dtb__240, dtb__241) -> (match (v_appHeadGlobal dtb__240) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__242) -> (match ((v_defRuntimeArity mc0) dtb__242) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__243) -> (if ((1 + (v_appArgCount dtb__240)) <= dtb__243) then ((v_allInlinableArg mc0) (Core.C_List__x58__x58_ (dtb__241, (v_appArgs dtb__240)))) else false)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__244, dtb__245) -> (if (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__244)) v_scalarArgSyms) then true else (if (v_isDivLike (Vuna_dIr_dSym.v_irRtSymText dtb__244)) then (v_divisorSafe dtb__245) else false)) then ((v_allInlinableArg mc0) dtb__245) else false)
  | _ -> (v_trivialArg mc1)
))

# 531 "app/Vuna/Target/Native/Inline.vuna"
let v_bodySmallEnough = (fun (inner : Vuna_dIr_dModel.t_Ir) -> (if ((Vuna_dIr_dModel.v_irSize inner) <= v_inlineSize) then true else (if ((Vuna_dIr_dModel.v_irSize inner) <= v_scalarInlineSize) then (v_scalarOnly inner) else false)))

# 89 "app/Vuna/Target/Native/Inline.vuna"
let v_inlinableBodyOfDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__246, dtb__247, dtb__248, dtb__249, dtb__250, dtb__251, dtb__252, dtb__253) -> (if dtb__252 then false else (match dtb__250 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__254, dtb__255, dtb__256) -> (if (v_bodySmallEnough dtb__256) then (Core.v_not (v_hasLam dtb__256)) else false)
  | _ -> false
))
  | _ -> failwith "DT: impossible branch"
))

# 622 "app/Vuna/Target/Native/Inline.vuna"
let v_duplicateLambda = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : int) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__257, dtb__258, dtb__259) -> (if (v_scalarOnly dtb__259) then (((Vuna_dIr_dModel.v_irSize dtb__259) * mc1) <= v_scalarInlineSize) else false)
  | _ -> false
))

# 704 "app/Vuna/Target/Native/Inline.vuna"
let v_tailInlineSize = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocTailInlineSize

# 707 "app/Vuna/Target/Native/Inline.vuna"
let v_tailInlineBudget = (Vuna_dIr_dPassTable.v_defaultOptConfig).Vuna_dIr_dPassTable.f_OptConfig_ocTailInlineBudget

# 816 "app/Vuna/Target/Native/Inline.vuna"
let v_tryTailInline = (fun (arities : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (_ucurrent : string) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (st : t_TInl) -> (if ((st).f_TInl_tiUsed >= v_tailInlineBudget) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut6 = ((v_findDef name) defs) in (match nd_uscrut6 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (match dtb__260 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__261, dtb__262, dtb__263, dtb__264, dtb__265, dtb__266, dtb__267, dtb__268) -> (if dtb__267 then B_dData_dMaybe.C_Maybe_Nothing else (match dtb__265 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__269, dtb__270, dtb__271) -> (let rbs = (v_runtimeBindersOf dtb__269) in (if ((B_dData_dList.v_length rbs) <> (B_dData_dList.v_length args)) then B_dData_dMaybe.C_Maybe_Nothing else (if (Core.v_not ((v_allInlinableArg arities) args)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((Vuna_dIr_dModel.v_irSize dtb__271) > v_tailInlineSize) then B_dData_dMaybe.C_Maybe_Nothing else (if (v_hasLam dtb__271) then B_dData_dMaybe.C_Maybe_Nothing else (let body2 = ((v_inlineBody ((v_pairBinders rbs) args)) dtb__271) in (let st2 = { st with f_TInl_tiUsed = ((st).f_TInl_tiUsed + 1); f_TInl_tiChanged = true } in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = body2; B_dData_dTuple.f_Tuple2_t2_u1 = st2 })))))))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))))

# 846 "app/Vuna/Target/Native/Inline.vuna"
let rec v_nameOrder = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : int) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__272, dtb__273) -> (((v_nameOrder dtb__273) (mc1 + 1)) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__272); B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, mc2)))
  | Core.C_List_Nil -> mc2
  | _ -> failwith "DT: impossible branch"
))

# 850 "app/Vuna/Target/Native/Inline.vuna"
let rec v_indexOfName = (fun (mc0 : string) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__274, dtb__275) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__274) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__274) else ((v_indexOfName mc0) dtb__275))
  | Core.C_List_Nil -> (0 - 1)
  | _ -> failwith "DT: impossible branch"
))

# 734 "app/Vuna/Target/Native/Inline.vuna"
let rec v_tailRw = (fun (fuel : int) (recNames : string Core.t_List) (order : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (arities : (string, int) B_dContainer_dHashMap.t_HashMap) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (current : string) (meIdx : int) (ir : Vuna_dIr_dModel.t_Ir) (st : t_TInl) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__276, dtb__277, dtb__278) -> (let p = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__278) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__276, dtb__277, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__279) -> (let p = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__279) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__280, dtb__281, dtb__282) -> (let pt = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__281) st) in (let pe = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__282) (B_dData_dTuple_dOps.v_secondOf pt)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf (dtb__280, (B_dData_dTuple_dOps.v_firstOf pt), (B_dData_dTuple_dOps.v_firstOf pe))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) }))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__283, dtb__284, dtb__285) -> (let p = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__285) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__283, dtb__284, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__286, dtb__287, dtb__288) -> (let p = (((((((((v_tailRw (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__288) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__286, dtb__287, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__289, dtb__290, dtb__291, dtb__292) -> (let pa = (((((((((v_tailRwAlts (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__292) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__289, dtb__290, dtb__291, (B_dData_dTuple_dOps.v_firstOf pa))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pa) })
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__293, dtb__294, dtb__295, dtb__296, dtb__297) -> (let pz = (((((((((v_tailRwAltM (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__295) st) in (let ps = (((((((((v_tailRwAltM (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__296) (B_dData_dTuple_dOps.v_secondOf pz)) in (let pc = (((((((((v_tailRwAltM (fuel - 1)) recNames) order) arities) defs) current) meIdx) dtb__297) (B_dData_dTuple_dOps.v_secondOf ps)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__293, dtb__294, (B_dData_dTuple_dOps.v_firstOf pz), (B_dData_dTuple_dOps.v_firstOf ps), (B_dData_dTuple_dOps.v_firstOf pc))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pc) })))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__298, dtb__299, dtb__300) -> (let flat = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__301) -> (if (Core.v_not ((v_memStr dtb__301) recNames)) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else (if (dtb__301 = current) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else (if (((v_indexOfName dtb__301) order) <= meIdx) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else (match ((((((v_tryTailInline arities) defs) current) dtb__301) (B_dData_dTuple_dOps.v_secondOf flat)) st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__302) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__302); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__302) }
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__303) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__304) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__305, dtb__306, dtb__307, dtb__308) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__309, dtb__310, dtb__311, dtb__312) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__313, dtb__314, dtb__315, dtb__316) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__317) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__318, dtb__319) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__320) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__321) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__322) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__323) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__324) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__325, dtb__326, dtb__327, dtb__328, dtb__329) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | _ -> failwith "DT: impossible branch"
)))
# 801 "app/Vuna/Target/Native/Inline.vuna"
and v_tailRwAltM = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc4 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc5 : string) (mc6 : int) (mc7 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc8 : t_TInl) -> (match mc7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__330) -> (let p = (((((((((v_tailRw mc0) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__330).Vuna_dIr_dModel.f_IrAlt_irAltBody) mc8) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__330).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__330).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf p) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }
  | _ -> failwith "DT: impossible branch"
))
# 808 "app/Vuna/Target/Native/Inline.vuna"
and v_tailRwAlts = (fun (mc0 : int) (mc1 : string Core.t_List) (mc2 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc4 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc5 : string) (mc6 : int) (mc7 : Vuna_dIr_dModel.t_IrAlt Core.t_List) (mc8 : t_TInl) -> (match mc7 with
  | Core.C_List__x58__x58_ (dtb__331, dtb__332) -> (let pa = (((((((((v_tailRw mc0) mc1) mc2) mc3) mc4) mc5) mc6) (dtb__331).Vuna_dIr_dModel.f_IrAlt_irAltBody) mc8) in (let pr = (((((((((v_tailRwAlts mc0) mc1) mc2) mc3) mc4) mc5) mc6) dtb__332) (B_dData_dTuple_dOps.v_secondOf pa)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__331).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__331).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf pa) }, (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc8 }
  | _ -> failwith "DT: impossible branch"
))

# 723 "app/Vuna/Target/Native/Inline.vuna"
let v_tailInlineOne = (fun (mc0 : string Core.t_List) (mc1 : (string, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc2 : (string, int) B_dContainer_dHashMap.t_HashMap) (mc3 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc4 : t_TInl) (mc5 : Vuna_dIr_dModel.t_IrDef) -> (match mc5 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__333, dtb__334, dtb__335, dtb__336, dtb__337, dtb__338, dtb__339, dtb__340) -> (if (Core.v_not ((v_memStr dtb__333) mc0)) then { mc4 with f_TInl_tiOut = (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_IrDef_IrDef (dtb__333, dtb__334, dtb__335, dtb__336, dtb__337, dtb__338, dtb__339, dtb__340)), (mc4).f_TInl_tiOut)) } else (let p = (((((((((v_tailRw 4) mc0) mc1) mc2) mc3) dtb__333) ((v_indexOfName dtb__333) mc1)) dtb__337) mc4) in (let d2 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__333, dtb__334, dtb__335, dtb__336, (B_dData_dTuple_dOps.v_firstOf p), dtb__338, dtb__339, dtb__340)) in { (B_dData_dTuple_dOps.v_secondOf p) with f_TInl_tiOut = (Core.C_List__x58__x58_ (d2, ((B_dData_dTuple_dOps.v_secondOf p)).f_TInl_tiOut)) })))
  | _ -> failwith "DT: impossible branch"
))

# 715 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineTailDefs = (fun (recNames : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let order = (((v_nameOrder defs) 0) Core.C_List_Nil) in (let arities = (v_arityTblOf defs) in (let st = (((B_dData_dList.v_foldl (fun (s : t_TInl) (d : Vuna_dIr_dModel.t_IrDef) -> ((((((v_tailInlineOne recNames) order) arities) defs) s) d))) { f_TInl_tiUsed = 0; f_TInl_tiChanged = false; f_TInl_tiOut = Core.C_List_Nil }) defs) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (st).f_TInl_tiOut); B_dData_dTuple.f_Tuple2_t2_u1 = (st).f_TInl_tiChanged }))))

# 913 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrSelfArgs = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__341, dtb__342, dtb__343) -> (let flat = (Vuna_dIr_dAnalysis.v_flattenApp mc1) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__344) -> (if (dtb__344 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf flat))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__345) -> ((v_lsrSelfArgs mc0) dtb__345)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 923 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrCounterIdx = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc2 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__346, dtb__347) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (let nd_uscrut9 = dtb__348 in (match nd_uscrut9 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__350, dtb__351) -> (match dtb__350 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__352) -> (match dtb__352 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__351 with
  | Core.C_List__x58__x58_ (dtb__353, dtb__354) -> (match dtb__353 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__355) -> (match dtb__354 with
  | Core.C_List__x58__x58_ (dtb__356, dtb__357) -> (match dtb__356 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__358) -> (if (dtb__358 = 1) then (match dtb__357 with
  | Core.C_List_Nil -> (if ((dtb__355).Vuna_dIr_dModel.f_IrBinder_irBinderId = (dtb__346).Vuna_dIr_dModel.f_IrBinder_irBinderId) then (B_dData_dMaybe.C_Maybe_Just (mc2)) else (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1)))
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
) else (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1)))
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
)
  | _ -> (((v_lsrCounterIdx dtb__347) dtb__349) (mc2 + 1))
))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 932 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrNthBinder = (fun (i : int) (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (if (i <= 0) then (match bs with
  | Core.C_List__x58__x58_ (dtb__359, dtb__360) -> (B_dData_dMaybe.C_Maybe_Just (dtb__359))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (match bs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__361, dtb__362) -> ((v_lsrNthBinder (i - 1)) dtb__362)
  | _ -> failwith "DT: impossible branch"
)))

# 943 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrSubKs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__363, dtb__364, dtb__365, dtb__366, dtb__367) -> ((v_lsrSubKs mc0) dtb__367)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__368) -> ((v_lsrSubKsList mc0) dtb__368)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__369, dtb__370, dtb__371, dtb__372, dtb__373) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__369)) ((B_dData_dList.v_append ((v_lsrSubKsAltM mc0) dtb__371)) ((B_dData_dList.v_append ((v_lsrSubKsAltM mc0) dtb__372)) ((v_lsrSubKsAltM mc0) dtb__373))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__374, dtb__375, dtb__376, dtb__377) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__376)) ((v_lsrSubKsAlts mc0) dtb__377))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__378, dtb__379, dtb__380) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__378)) ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__379)) ((v_lsrSubKs mc0) dtb__380)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__381, dtb__382, dtb__383) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__382)) ((v_lsrSubKs mc0) dtb__383))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__384, dtb__385, dtb__386) -> ((v_lsrSubKs mc0) dtb__386)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__387, dtb__388, dtb__389) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__388)) ((v_lsrSubKs mc0) dtb__389))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__390, dtb__391, dtb__392) -> ((v_lsrSubKs mc0) dtb__392)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__393, dtb__394) -> (match dtb__393 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__395) -> (match dtb__395 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__394 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (match dtb__396 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__398) -> (match dtb__397 with
  | Core.C_List__x58__x58_ (dtb__399, dtb__400) -> (match dtb__399 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__401) -> (match dtb__400 with
  | Core.C_List_Nil -> (if (if ((dtb__398).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then (dtb__401 > 1) else false) then (Core.C_List__x58__x58_ (dtb__401, Core.C_List_Nil)) else ((v_lsrSubKsList mc0) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__398)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__401)), Core.C_List_Nil))))))
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | _ -> ((v_lsrSubKsList mc0) dtb__394)
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__402, dtb__403, dtb__404, dtb__405) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__402)) ((v_lsrSubKsFields mc0) dtb__404))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__406, dtb__407, dtb__408, dtb__409) -> ((v_lsrSubKs mc0) dtb__406)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__410, dtb__411, dtb__412, dtb__413) -> ((v_lsrSubKsList mc0) dtb__413)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__414) -> ((v_lsrSubKs mc0) dtb__414)
  | _ -> Core.C_List_Nil
))
# 965 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrSubKsList = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__415, dtb__416) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) dtb__415)) ((v_lsrSubKsList mc0) dtb__416))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 969 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrSubKsFields = (fun (mc0 : int) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) (B_dData_dTuple_dOps.v_secondOf dtb__417))) ((v_lsrSubKsFields mc0) dtb__418))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 973 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrSubKsAlts = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__419, dtb__420) -> ((B_dData_dList.v_append ((v_lsrSubKs mc0) (dtb__419).Vuna_dIr_dModel.f_IrAlt_irAltBody)) ((v_lsrSubKsAlts mc0) dtb__420))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 977 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrSubKsAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__421) -> ((v_lsrSubKs mc0) (dtb__421).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 981 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrCountVar = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__422, dtb__423, dtb__424, dtb__425, dtb__426) -> ((v_lsrCountVar mc0) dtb__426)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__427) -> ((v_lsrCountList mc0) dtb__427)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__428, dtb__429, dtb__430, dtb__431, dtb__432) -> (((((v_lsrCountVar mc0) dtb__428) + ((v_lsrCountAltM mc0) dtb__430)) + ((v_lsrCountAltM mc0) dtb__431)) + ((v_lsrCountAltM mc0) dtb__432))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__433, dtb__434, dtb__435, dtb__436) -> (((v_lsrCountVar mc0) dtb__435) + ((v_lsrCountAlts mc0) dtb__436))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__437, dtb__438, dtb__439) -> ((((v_lsrCountVar mc0) dtb__437) + ((v_lsrCountVar mc0) dtb__438)) + ((v_lsrCountVar mc0) dtb__439))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__440, dtb__441, dtb__442) -> (((v_lsrCountVar mc0) dtb__441) + ((v_lsrCountVar mc0) dtb__442))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__443, dtb__444, dtb__445) -> ((v_lsrCountVar mc0) dtb__445)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__446, dtb__447, dtb__448) -> (((v_lsrCountVar mc0) dtb__447) + ((v_lsrCountVar mc0) dtb__448))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__449, dtb__450, dtb__451) -> ((v_lsrCountVar mc0) dtb__451)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__452, dtb__453) -> ((v_lsrCountList mc0) dtb__453)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__454, dtb__455, dtb__456, dtb__457) -> (((v_lsrCountVar mc0) dtb__454) + ((v_lsrCountFields mc0) dtb__456))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__458, dtb__459, dtb__460, dtb__461) -> ((v_lsrCountVar mc0) dtb__458)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__462, dtb__463, dtb__464, dtb__465) -> ((v_lsrCountList mc0) dtb__465)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__466) -> ((v_lsrCountVar mc0) dtb__466)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__467) -> (if ((dtb__467).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then 1 else 0)
  | _ -> 0
))
# 1022 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountList = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__468, dtb__469) -> (((v_lsrCountVar mc0) dtb__468) + ((v_lsrCountList mc0) dtb__469))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1026 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountFields = (fun (mc0 : int) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__470, dtb__471) -> (((v_lsrCountVar mc0) (B_dData_dTuple_dOps.v_secondOf dtb__470)) + ((v_lsrCountFields mc0) dtb__471))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1030 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountAlts = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__472, dtb__473) -> (((v_lsrCountVar mc0) (dtb__472).Vuna_dIr_dModel.f_IrAlt_irAltBody) + ((v_lsrCountAlts mc0) dtb__473))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1034 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__474) -> ((v_lsrCountVar mc0) (dtb__474).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1000 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrCountGlobal = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__475, dtb__476, dtb__477, dtb__478, dtb__479) -> ((v_lsrCountGlobal mc0) dtb__479)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__480) -> ((v_lsrCountGlobalList mc0) dtb__480)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__481, dtb__482, dtb__483, dtb__484, dtb__485) -> (((((v_lsrCountGlobal mc0) dtb__481) + ((v_lsrCountGlobalAltM mc0) dtb__483)) + ((v_lsrCountGlobalAltM mc0) dtb__484)) + ((v_lsrCountGlobalAltM mc0) dtb__485))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__486, dtb__487, dtb__488, dtb__489) -> (((v_lsrCountGlobal mc0) dtb__488) + ((v_lsrCountGlobalAlts mc0) dtb__489))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__490, dtb__491, dtb__492) -> ((((v_lsrCountGlobal mc0) dtb__490) + ((v_lsrCountGlobal mc0) dtb__491)) + ((v_lsrCountGlobal mc0) dtb__492))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__493, dtb__494, dtb__495) -> (((v_lsrCountGlobal mc0) dtb__494) + ((v_lsrCountGlobal mc0) dtb__495))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__496, dtb__497, dtb__498) -> ((v_lsrCountGlobal mc0) dtb__498)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__499, dtb__500, dtb__501) -> (((v_lsrCountGlobal mc0) dtb__500) + ((v_lsrCountGlobal mc0) dtb__501))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__502, dtb__503, dtb__504) -> ((v_lsrCountGlobal mc0) dtb__504)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__505, dtb__506) -> ((v_lsrCountGlobalList mc0) dtb__506)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__507, dtb__508, dtb__509, dtb__510) -> (((v_lsrCountGlobal mc0) dtb__507) + ((v_lsrCountGlobalFields mc0) dtb__509))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__511, dtb__512, dtb__513, dtb__514) -> ((v_lsrCountGlobal mc0) dtb__511)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__515, dtb__516, dtb__517, dtb__518) -> ((v_lsrCountGlobalList mc0) dtb__518)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__519) -> ((v_lsrCountGlobal mc0) dtb__519)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__520) -> (if (dtb__520 = mc0) then 1 else 0)
  | _ -> 0
))
# 1038 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountGlobalList = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__521, dtb__522) -> (((v_lsrCountGlobal mc0) dtb__521) + ((v_lsrCountGlobalList mc0) dtb__522))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1042 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountGlobalFields = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__523, dtb__524) -> (((v_lsrCountGlobal mc0) (B_dData_dTuple_dOps.v_secondOf dtb__523)) + ((v_lsrCountGlobalFields mc0) dtb__524))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1047 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountGlobalAlts = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__525, dtb__526) -> (((v_lsrCountGlobal mc0) (dtb__525).Vuna_dIr_dModel.f_IrAlt_irAltBody) + ((v_lsrCountGlobalAlts mc0) dtb__526))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 1051 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCountGlobalAltM = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__527) -> ((v_lsrCountGlobal mc0) (dtb__527).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 886 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrPlanOf = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__528, dtb__529, dtb__530, dtb__531, dtb__532, dtb__533, dtb__534, dtb__535) -> (match dtb__532 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__536, dtb__537, dtb__538) -> (let nd_uscrut12 = dtb__538 in (match nd_uscrut12 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__539, dtb__540, dtb__541) -> (match dtb__539 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__542, dtb__543) -> (match dtb__542 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__544) -> (match dtb__544 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeInt -> (match dtb__543 with
  | Core.C_List__x58__x58_ (dtb__545, dtb__546) -> (match dtb__545 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__547) -> (match dtb__546 with
  | Core.C_List__x58__x58_ (dtb__548, dtb__549) -> (match dtb__548 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__550) -> (if (dtb__550 = 0) then (match dtb__549 with
  | Core.C_List_Nil -> (match ((v_lsrSelfArgs dtb__528) dtb__541) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (let rbs = (v_runtimeBindersOf dtb__536) in (if ((B_dData_dList.v_length dtb__551) <> dtb__529) then B_dData_dMaybe.C_Maybe_Nothing else (match (((v_lsrCounterIdx rbs) dtb__551) 0) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__552) -> (match ((v_lsrNthBinder dtb__552) rbs) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (if (if (if ((dtb__553).Vuna_dIr_dModel.f_IrBinder_irBinderId = (dtb__547).Vuna_dIr_dModel.f_IrBinder_irBinderId) then (((v_lsrCountVar (dtb__553).Vuna_dIr_dModel.f_IrBinder_irBinderId) dtb__538) = 3) else false) then (((v_lsrCountGlobal dtb__528) dtb__538) = 1) else false) then (let nd_uscrut35 = ((v_lsrSubKs (dtb__553).Vuna_dIr_dModel.f_IrBinder_irBinderId) dtb__538) in (match nd_uscrut35 with
  | Core.C_List__x58__x58_ (dtb__554, dtb__555) -> (match dtb__555 with
  | Core.C_List_Nil -> (if (dtb__554 > 1) then (B_dData_dMaybe.C_Maybe_Just ({ f_LsrPlan_lsrName = dtb__528; f_LsrPlan_lsrArity = dtb__529; f_LsrPlan_lsrIdx = dtb__552; f_LsrPlan_lsrId = (dtb__553).Vuna_dIr_dModel.f_IrBinder_irBinderId; f_LsrPlan_lsrK = dtb__554 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 879 "app/Vuna/Target/Native/Inline.vuna"
let rec v_firstLsrPlan = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__556, dtb__557) -> (match (v_lsrPlanOf dtb__556) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__558) -> (B_dData_dMaybe.C_Maybe_Just (dtb__558))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_firstLsrPlan dtb__557)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1112 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrFindEither = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List B_dData_dMaybe.t_Maybe) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (B_dData_dMaybe.C_Maybe_Just (dtb__559))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Just (dtb__560) -> (B_dData_dMaybe.C_Maybe_Just (dtb__560))
  | _ -> failwith "DT: impossible branch"
))

# 1082 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrFindCallArgs = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__561, dtb__562, dtb__563) -> (let flat = (Vuna_dIr_dAnalysis.v_flattenApp mc1) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__564) -> (if (dtb__564 = mc0) then (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_secondOf flat))) else ((v_lsrFindChildCall mc0) mc1))
  | _ -> ((v_lsrFindChildCall mc0) mc1)
))
  | _ -> ((v_lsrFindChildCall mc0) mc1)
))
# 1091 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindChildCall = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__565, dtb__566, dtb__567, dtb__568, dtb__569) -> ((v_lsrFindCallArgs mc0) dtb__569)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__570) -> ((v_lsrFindInList mc0) dtb__570)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__571, dtb__572, dtb__573, dtb__574, dtb__575) -> (((((v_lsrFindFirstAlt mc0) dtb__571) dtb__573) dtb__574) dtb__575)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__576, dtb__577, dtb__578, dtb__579) -> (((v_lsrFindEither mc0) ((v_lsrFindCallArgs mc0) dtb__578)) ((v_lsrFindInAlts mc0) dtb__579))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__580, dtb__581, dtb__582) -> ((v_lsrFindFirst mc0) (Core.C_List__x58__x58_ (dtb__580, (Core.C_List__x58__x58_ (dtb__581, (Core.C_List__x58__x58_ (dtb__582, Core.C_List_Nil)))))))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__583, dtb__584, dtb__585) -> (((v_lsrFindEither mc0) ((v_lsrFindCallArgs mc0) dtb__584)) ((v_lsrFindCallArgs mc0) dtb__585))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__586, dtb__587, dtb__588) -> ((v_lsrFindCallArgs mc0) dtb__588)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__589, dtb__590, dtb__591) -> (((v_lsrFindEither mc0) ((v_lsrFindCallArgs mc0) dtb__590)) ((v_lsrFindCallArgs mc0) dtb__591))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__592, dtb__593, dtb__594) -> ((v_lsrFindCallArgs mc0) dtb__594)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__595, dtb__596) -> ((v_lsrFindInList mc0) dtb__596)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__597, dtb__598, dtb__599, dtb__600) -> (((v_lsrFindEither mc0) ((v_lsrFindCallArgs mc0) dtb__597)) ((v_lsrFindInFields mc0) dtb__599))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__601, dtb__602, dtb__603, dtb__604) -> ((v_lsrFindCallArgs mc0) dtb__601)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__605, dtb__606, dtb__607, dtb__608) -> ((v_lsrFindInList mc0) dtb__608)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__609) -> ((v_lsrFindCallArgs mc0) dtb__609)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1117 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindFirst = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__610, dtb__611) -> (match ((v_lsrFindCallArgs mc0) dtb__610) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__612) -> (B_dData_dMaybe.C_Maybe_Just (dtb__612))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_lsrFindFirst mc0) dtb__611)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1124 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindFirstAlt = (fun (name : string) (scrut : Vuna_dIr_dModel.t_Ir) (z : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (su : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (c : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match ((v_lsrFindCallArgs name) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__613) -> (B_dData_dMaybe.C_Maybe_Just (dtb__613))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lsrFindAlt name) z) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just (dtb__614))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((v_lsrFindAlt name) su) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__615) -> (B_dData_dMaybe.C_Maybe_Just (dtb__615))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_lsrFindAlt name) c)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
# 1136 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindAlt = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> ((v_lsrFindCallArgs mc0) (dtb__616).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1140 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindInList = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__617, dtb__618) -> (match ((v_lsrFindCallArgs mc0) dtb__617) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (B_dData_dMaybe.C_Maybe_Just (dtb__619))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_lsrFindInList mc0) dtb__618)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1147 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindInFields = (fun (mc0 : string) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__620, dtb__621) -> (match ((v_lsrFindCallArgs mc0) (B_dData_dTuple_dOps.v_secondOf dtb__620)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__622) -> (B_dData_dMaybe.C_Maybe_Just (dtb__622))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_lsrFindInFields mc0) dtb__621)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1154 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrFindInAlts = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__623, dtb__624) -> (match ((v_lsrFindCallArgs mc0) (dtb__623).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (B_dData_dMaybe.C_Maybe_Just (dtb__625))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_lsrFindInAlts mc0) dtb__624)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1078 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrCallerArgs = (fun (plan : t_LsrPlan) (ir : Vuna_dIr_dModel.t_Ir) -> (if (((v_lsrCountGlobal (plan).f_LsrPlan_lsrName) ir) <> 1) then B_dData_dMaybe.C_Maybe_Nothing else ((v_lsrFindCallArgs (plan).f_LsrPlan_lsrName) ir)))

# 1168 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrFuelOf = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (64 + (8 * (Vuna_dIr_dModel.v_irSize ir))))

# 1174 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrRw = (fun (fuel : int) (id : int) (k : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let nd_uscrut4 = ir in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__626) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__627) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__628) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__629) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__630) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__631) -> ir
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__632) -> ir
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__633, dtb__634, dtb__635, dtb__636, dtb__637) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__633, dtb__634, dtb__635, dtb__636, ((((v_lsrRw (fuel - 1)) id) k) dtb__637)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__638) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__638)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__639, dtb__640, dtb__641, dtb__642, dtb__643) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_lsrRw (fuel - 1)) id) k) dtb__639), dtb__640, ((((v_lsrRwAltM (fuel - 1)) id) k) dtb__641), ((((v_lsrRwAltM (fuel - 1)) id) k) dtb__642), ((((v_lsrRwAltM (fuel - 1)) id) k) dtb__643)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__644, dtb__645, dtb__646, dtb__647) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__644, dtb__645, ((((v_lsrRw (fuel - 1)) id) k) dtb__646), ((B_dData_dList.v_map (((v_lsrRwAlt (fuel - 1)) id) k)) dtb__647)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__648, dtb__649, dtb__650) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_lsrRw (fuel - 1)) id) k) dtb__648), ((((v_lsrRw (fuel - 1)) id) k) dtb__649), ((((v_lsrRw (fuel - 1)) id) k) dtb__650)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__651, dtb__652, dtb__653) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__651, ((((v_lsrRw (fuel - 1)) id) k) dtb__652), ((((v_lsrRw (fuel - 1)) id) k) dtb__653)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__654, dtb__655, dtb__656) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__654, dtb__655, ((((v_lsrRw (fuel - 1)) id) k) dtb__656)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__657, dtb__658, dtb__659) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__657, ((((v_lsrRw (fuel - 1)) id) k) dtb__658), ((((v_lsrRw (fuel - 1)) id) k) dtb__659)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__660, dtb__661, dtb__662) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__660, dtb__661, ((((v_lsrRw (fuel - 1)) id) k) dtb__662)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, dtb__664) -> (match dtb__663 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__665) -> (match dtb__665 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtLeInt -> (match dtb__664 with
  | Core.C_List__x58__x58_ (dtb__666, dtb__667) -> (match dtb__666 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__668) -> (match dtb__667 with
  | Core.C_List__x58__x58_ (dtb__669, dtb__670) -> (match dtb__669 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__671) -> (if (dtb__671 = 0) then (match dtb__670 with
  | Core.C_List_Nil -> (if ((dtb__668).Vuna_dIr_dModel.f_IrBinder_irBinderId = id) then (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtLeInt)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__668)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((0 - k))), Core.C_List_Nil)))))) else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtLeInt)), ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__668)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (0)), Core.C_List_Nil))))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
) else (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__664 with
  | Core.C_List__x58__x58_ (dtb__672, dtb__673) -> (match dtb__672 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__674) -> (match dtb__673 with
  | Core.C_List__x58__x58_ (dtb__675, dtb__676) -> (match dtb__675 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__677) -> (match dtb__676 with
  | Core.C_List_Nil -> (if (if ((dtb__674).Vuna_dIr_dModel.f_IrBinder_irBinderId = id) then (dtb__677 = k) else false) then (Vuna_dIr_dModel.C_Ir_IrVar (dtb__674)) else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (dtb__674)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__677)), Core.C_List_Nil))))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__663, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__664)))
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__678, dtb__679, dtb__680, dtb__681) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_lsrRw (fuel - 1)) id) k) dtb__678), dtb__679, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_lsrRw (fuel - 1)) id) k) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__680), dtb__681))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__682, dtb__683, dtb__684, dtb__685) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_lsrRw (fuel - 1)) id) k) dtb__682), dtb__683, dtb__684, dtb__685))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__686, dtb__687, dtb__688, dtb__689) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__686, dtb__687, dtb__688, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (fuel - 1)) id) k) x))) dtb__689)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__690) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_lsrRw (fuel - 1)) id) k) dtb__690)))
  | _ -> failwith "DT: impossible branch"
))))
# 1204 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrRwAlt = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrAlt) -> (match mc3 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__691; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__692; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__693 } -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__691; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__692; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_lsrRw (mc0 - 1)) mc1) mc2) dtb__693) }
  | _ -> failwith "DT: impossible branch"
))
# 1207 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrRwAltM = (fun (mc0 : int) (mc1 : int) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__694) -> (B_dData_dMaybe.C_Maybe_Just (((((v_lsrRwAlt (mc0 - 1)) mc1) mc2) dtb__694)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1171 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrRewriteBody = (fun (plan : t_LsrPlan) (body : Vuna_dIr_dModel.t_Ir) -> ((((v_lsrRw (v_lsrFuelOf body)) (plan).f_LsrPlan_lsrId) (plan).f_LsrPlan_lsrK) body))

# 1258 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrArgAt = (fun (i : int) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (i <= 0) then (match args with
  | Core.C_List__x58__x58_ (dtb__695, dtb__696) -> (B_dData_dMaybe.C_Maybe_Just (dtb__695))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
) else (match args with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__697, dtb__698) -> ((v_lsrArgAt (i - 1)) dtb__698)
  | _ -> failwith "DT: impossible branch"
)))

# 1059 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrCallersGo = (fun (mc0 : t_LsrPlan) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__699, dtb__700) -> (match dtb__699 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__701, dtb__702, dtb__703, dtb__704, dtb__705, dtb__706, dtb__707, dtb__708) -> (if (dtb__701 = (mc0).f_LsrPlan_lsrName) then ((v_lsrCallersGo mc0) dtb__700) else (if (((v_lsrCountGlobal (mc0).f_LsrPlan_lsrName) dtb__705) = 0) then ((v_lsrCallersGo mc0) dtb__700) else (match ((v_lsrCallerArgs mc0) dtb__705) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__709) -> (if ((B_dData_dList.v_length dtb__709) = (mc0).f_LsrPlan_lsrArity) then (let nd_uscrut15 = ((v_lsrArgAt (mc0).f_LsrPlan_lsrIdx) dtb__709) in (match nd_uscrut15 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (match dtb__710 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__711) -> (if (dtb__711 >= 0) then ((v_lsrCallersGo mc0) dtb__700) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_Unit_MkUnit))
  | _ -> failwith "DT: impossible branch"
))

# 1056 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrCallersOf = (fun (plan : t_LsrPlan) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_lsrCallersGo plan) defs))

# 1269 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_lsrReplaceAt = (fun (i : int) (x : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (i <= 0) then (match args with
  | Core.C_List__x58__x58_ (dtb__712, dtb__713) -> (Core.C_List__x58__x58_ (x, dtb__713))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ (x, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
) else (match args with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__714, dtb__715) -> (Core.C_List__x58__x58_ (dtb__714, (((v_lsrReplaceAt (i - 1)) x) dtb__715)))
  | _ -> failwith "DT: impossible branch"
)))

# 1211 "app/Vuna/Target/Native/Inline.vuna"
let rec v_lsrRewriteCaller = (fun (fuel : int) (plan : t_LsrPlan) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__716, dtb__717, dtb__718) -> (let flat = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__719) -> (if (dtb__719 = (plan).f_LsrPlan_lsrName) then (let nd_uscrut8 = ((v_lsrArgAt (plan).f_LsrPlan_lsrIdx) (B_dData_dTuple_dOps.v_secondOf flat)) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__720) -> (match dtb__720 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__721) -> ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal ((plan).f_LsrPlan_lsrName))) (((v_lsrReplaceAt (plan).f_LsrPlan_lsrIdx) (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt (dtb__721)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((plan).f_LsrPlan_lsrK)), Core.C_List_Nil))))))) (B_dData_dTuple_dOps.v_secondOf flat)))
  | _ -> ir
)
  | _ -> ir
)) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__716, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__717), (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__718))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__716, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__717), (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__718)))
))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__722) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_lsrRewriteCaller (fuel - 1)) plan) dtb__722)))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__723, dtb__724, dtb__725, dtb__726) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__723, dtb__724, dtb__725, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_lsrRewriteCaller (fuel - 1)) plan) x))) dtb__726)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__727, dtb__728, dtb__729, dtb__730) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_lsrRewriteCaller (fuel - 1)) plan) dtb__727), dtb__728, dtb__729, dtb__730))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__731, dtb__732, dtb__733, dtb__734) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_lsrRewriteCaller (fuel - 1)) plan) dtb__731), dtb__732, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_lsrRewriteCaller (fuel - 1)) plan) (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__733), dtb__734))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__735, dtb__736) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__735, ((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_lsrRewriteCaller (fuel - 1)) plan) x))) dtb__736)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__737, dtb__738, dtb__739) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__737, dtb__738, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__739)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__740, dtb__741, dtb__742) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__740, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__741), (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__742)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__743, dtb__744, dtb__745) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__743, dtb__744, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__745)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__746, dtb__747, dtb__748) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_lsrRewriteCaller (fuel - 1)) plan) dtb__746), (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__747), (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__748)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__749, dtb__750, dtb__751, dtb__752) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__749, dtb__750, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__751), ((B_dData_dList.v_map ((v_lsrCallerAlt (fuel - 1)) plan)) dtb__752)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__753, dtb__754, dtb__755, dtb__756, dtb__757) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_lsrRewriteCaller (fuel - 1)) plan) dtb__753), dtb__754, (((v_lsrCallerAltM (fuel - 1)) plan) dtb__755), (((v_lsrCallerAltM (fuel - 1)) plan) dtb__756), (((v_lsrCallerAltM (fuel - 1)) plan) dtb__757)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__758) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map (fun (x : Vuna_dIr_dModel.t_Ir) -> (((v_lsrRewriteCaller (fuel - 1)) plan) x))) dtb__758)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__759, dtb__760, dtb__761, dtb__762, dtb__763) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__759, dtb__760, dtb__761, dtb__762, (((v_lsrRewriteCaller (fuel - 1)) plan) dtb__763)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__764) -> ir
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__765) -> ir
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__766) -> ir
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__767) -> ir
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__768) -> ir
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__769) -> ir
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__770) -> ir
  | _ -> failwith "DT: impossible branch"
)))
# 1250 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCallerAlt = (fun (mc0 : int) (mc1 : t_LsrPlan) (mc2 : Vuna_dIr_dModel.t_IrAlt) -> (match mc2 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__771; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__772; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__773 } -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__771; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__772; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_lsrRewriteCaller (mc0 - 1)) mc1) dtb__773) }
  | _ -> failwith "DT: impossible branch"
))
# 1254 "app/Vuna/Target/Native/Inline.vuna"
and v_lsrCallerAltM = (fun (mc0 : int) (mc1 : t_LsrPlan) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__774) -> (B_dData_dMaybe.C_Maybe_Just ((((v_lsrCallerAlt (mc0 - 1)) mc1) dtb__774)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1161 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrApply = (fun (mc0 : t_LsrPlan) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__775, dtb__776, dtb__777, dtb__778, dtb__779, dtb__780, dtb__781, dtb__782) -> (if (dtb__775 = (mc0).f_LsrPlan_lsrName) then (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__775, dtb__776, dtb__777, dtb__778, ((v_lsrRewriteBody mc0) dtb__779), dtb__780, dtb__781, dtb__782)) else (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__775, dtb__776, dtb__777, dtb__778, (((v_lsrRewriteCaller (v_lsrFuelOf dtb__779)) mc0) dtb__779), dtb__780, dtb__781, dtb__782)))
  | _ -> failwith "DT: impossible branch"
))

# 870 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match (v_firstLsrPlan defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> defs
  | B_dData_dMaybe.C_Maybe_Just (dtb__783) -> (match ((v_lsrCallersOf dtb__783) defs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> defs
  | B_dData_dMaybe.C_Maybe_Just (dtb__784) -> ((B_dData_dList.v_map (v_lsrApply dtb__783)) defs)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 1319 "app/Vuna/Target/Native/Inline.vuna"
let v_foldAdd = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__785) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__786) -> (Vuna_dIr_dModel.C_Ir_IrInt ((dtb__785 + dtb__786)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__787, dtb__788) -> (match dtb__787 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__789) -> (match dtb__789 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtAdd -> (match dtb__788 with
  | Core.C_List__x58__x58_ (dtb__790, dtb__791) -> (match dtb__791 with
  | Core.C_List__x58__x58_ (dtb__792, dtb__793) -> (match dtb__792 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__794) -> (match dtb__793 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__795) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (dtb__790, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((dtb__794 + dtb__795))), Core.C_List_Nil))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtAdd)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
))

# 1324 "app/Vuna/Target/Native/Inline.vuna"
let v_foldSub = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__796) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__797) -> (Vuna_dIr_dModel.C_Ir_IrInt ((dtb__796 - dtb__797)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__798, dtb__799) -> (match dtb__798 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__800) -> (match dtb__800 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__799 with
  | Core.C_List__x58__x58_ (dtb__801, dtb__802) -> (match dtb__802 with
  | Core.C_List__x58__x58_ (dtb__803, dtb__804) -> (match dtb__803 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__805) -> (match dtb__804 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__806) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (dtb__801, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((dtb__805 + dtb__806))), Core.C_List_Nil))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__807) -> (if (dtb__807 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__808) -> (if (dtb__808 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__809) -> (if (dtb__809 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__810) -> (if (dtb__810 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__811) -> (if (dtb__811 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__812) -> (if (dtb__812 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__813) -> (if (dtb__813 = 0) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtSub)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
))

# 1330 "app/Vuna/Target/Native/Inline.vuna"
let v_foldMul = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__814) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__815) -> (Vuna_dIr_dModel.C_Ir_IrInt ((dtb__814 * dtb__815)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__816, dtb__817) -> (match dtb__816 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__818) -> (match dtb__818 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtMul -> (match dtb__817 with
  | Core.C_List__x58__x58_ (dtb__819, dtb__820) -> (match dtb__820 with
  | Core.C_List__x58__x58_ (dtb__821, dtb__822) -> (match dtb__821 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__823) -> (match dtb__822 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__824) -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (dtb__819, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrInt ((dtb__823 * dtb__824))), Core.C_List_Nil))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__825) -> (if (dtb__825 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__826) -> (if (dtb__826 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__827) -> (if (dtb__827 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__828) -> (if (dtb__828 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__829) -> (if (dtb__829 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__830) -> (if (dtb__830 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
)
  | _ -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__831) -> (if (dtb__831 = 1) then mc0 else (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil)))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtMul)), (Core.C_List__x58__x58_ (mc0, (Core.C_List__x58__x58_ (mc1, Core.C_List_Nil))))))
)
))

# 1360 "app/Vuna/Target/Native/Inline.vuna"
let rec v_pureCond = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__832, dtb__833) -> (if (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__832)) v_scalarArgSyms) then (Core.v_not (v_isDivLike (Vuna_dIr_dSym.v_irRtSymText dtb__832))) else false) then (v_allPure dtb__833) else false)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__834) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__835) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__836) -> true
  | _ -> false
))
# 1368 "app/Vuna/Target/Native/Inline.vuna"
and v_allPure = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__837, dtb__838) -> (if (v_pureCond dtb__837) then (v_allPure dtb__838) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 602 "app/Vuna/Target/Native/Inline.vuna"
let rec v_inlineReps = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__839, dtb__840) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__841, dtb__842) -> (match ((((v_inlineReps mc0) dtb__840) dtb__842) mc3) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__843; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__844; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__845 } -> (let uses = ((v_countBinderUses (dtb__839).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc3) in (let fresh = ((Vuna_dIr_dModel.v_mkIrBinder (Vuna_dIr_dSynthetic.v_backendBinderId dtb__845)) ("inline" ^ (string_of_int dtb__845))) in (let bindFresh = { B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__839).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.C_Ir_IrVar (fresh)) }, dtb__843)); B_dData_dTuple.f_Tuple3_t3_u1 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = fresh; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 }, dtb__844)); B_dData_dTuple.f_Tuple3_t3_u2 = (dtb__845 + 1) } in (if (uses = 0) then (if (v_pureCond dtb__841) then { B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__839).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 }, dtb__843)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__844; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__845 } else bindFresh) else (if (if (if (v_trivialArg dtb__841) then true else (uses <= 1)) then true else ((v_duplicateLambda dtb__841) uses)) then { B_dData_dTuple.f_Tuple3_t3_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__839).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__841 }, dtb__843)); B_dData_dTuple.f_Tuple3_t3_u1 = dtb__844; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__845 } else bindFresh)))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple3_t3_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u1 = Core.C_List_Nil; B_dData_dTuple.f_Tuple3_t3_u2 = mc0 }
  | _ -> failwith "DT: impossible branch"
))

# 363 "app/Vuna/Target/Native/Inline.vuna"
let v_tryInline = (fun (_udefs : Vuna_dIr_dModel.t_IrDef Core.t_List) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (st : t_Inl) -> (if ((v_memStr name) (st).f_Inl_inlRec) then B_dData_dMaybe.C_Maybe_Nothing else (if ((st).f_Inl_inlUsed >= v_inlineBudget) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut4 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (st).f_Inl_inlOk) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__846) -> (if dtb__846 then (let nd_uscrut7 = ((((B_dContainer_dHashMap.v_lookup B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) name) (st).f_Inl_inlDefs) in (match nd_uscrut7 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__847) -> (match dtb__847 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__848, dtb__849, dtb__850, dtb__851, dtb__852, dtb__853, dtb__854, dtb__855) -> (match dtb__852 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__856, dtb__857, dtb__858) -> (let rbs = (v_runtimeBindersOf dtb__856) in (if ((B_dData_dList.v_length rbs) <> (B_dData_dList.v_length args)) then B_dData_dMaybe.C_Maybe_Nothing else (if (Core.v_not ((v_allInlinableArg (st).f_Inl_inlArity) args)) then B_dData_dMaybe.C_Maybe_Nothing else (match ((((v_inlineReps (st).f_Inl_inlNext) rbs) args) dtb__858) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__859; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__860; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__861 } -> (let body2 = (Vuna_dIr_dTailMark.v_stripTail ((v_wrapInlineLets dtb__860) ((v_inlineBody dtb__859) dtb__858))) in (let st2 = { st with f_Inl_inlUsed = ((st).f_Inl_inlUsed + 1); f_Inl_inlCount = ((st).f_Inl_inlCount + 1); f_Inl_inlNext = dtb__861; f_Inl_inlHits = ((st).f_Inl_inlHits + 1) } in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = body2; B_dData_dTuple.f_Tuple2_t2_u1 = st2 }))))
  | _ -> failwith "DT: impossible branch"
))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))))

# 113 "app/Vuna/Target/Native/Inline.vuna"
let rec v_rw = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) (st : t_Inl) -> (if (if (fuel <= 0) then true else ((st).f_Inl_inlFuel <= 0)) then { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st } else ((((v_rwGo fuel) defs) ir) { st with f_Inl_inlNodes = ((st).f_Inl_inlNodes + 1); f_Inl_inlFuel = ((st).f_Inl_inlFuel - 1) })))
# 120 "app/Vuna/Target/Native/Inline.vuna"
and v_rwGo = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) (st : t_Inl) -> (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__862, dtb__863, dtb__864) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp ir) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__865, dtb__866, dtb__867) -> ((((v_rw (fuel - 1)) defs) (Vuna_dIr_dModel.C_Ir_IrIf (dtb__865, ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__866) args), ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__867) args)))) st)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__868, dtb__869, dtb__870) -> (let pb = ((((v_rw (fuel - 1)) defs) dtb__870) st) in (let inner1 = (B_dData_dTuple_dOps.v_firstOf pb) in (if (if (if ((B_dData_dList.v_length (v_runtimeBindersOf dtb__868)) = (B_dData_dList.v_length args)) then (v_scalarOnly inner1) else false) then ((Vuna_dIr_dModel.v_irSize inner1) <= v_scalarInlineSize) else false) then (match ((((v_inlineReps (st).f_Inl_inlNext) (v_runtimeBindersOf dtb__868)) args) inner1) with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__871; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__872; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__873 } -> (let st2 = { (B_dData_dTuple_dOps.v_secondOf pb) with f_Inl_inlNext = dtb__873 } in ((((v_rw (fuel - 1)) defs) (Vuna_dIr_dTailMark.v_stripTail ((v_wrapInlineLets dtb__872) ((v_inlineBody dtb__871) inner1)))) st2))
  | _ -> failwith "DT: impossible branch"
) else (((((v_rwApp (fuel - 1)) defs) (Vuna_dIr_dModel.C_Ir_IrLam (dtb__868, dtb__869, inner1))) args) (B_dData_dTuple_dOps.v_secondOf pb)))))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__874) -> (match ((v_defRuntimeArity (st).f_Inl_inlArity) dtb__874) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__875) -> (if ((B_dData_dList.v_length args) > dtb__875) then (let sp = ((v_splitAt dtb__875) args) in (let firstApp = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__874))) (B_dData_dTuple_dOps.v_firstOf sp)) in (let p1 = ((((v_rw (fuel - 1)) defs) firstApp) st) in (((((v_rwApplied (fuel - 1)) defs) (B_dData_dTuple_dOps.v_firstOf p1)) (B_dData_dTuple_dOps.v_secondOf sp)) (B_dData_dTuple_dOps.v_secondOf p1))))) else (match ((((v_tryInline defs) dtb__874) args) st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__876) -> ((((v_rw (fuel - 1)) defs) (B_dData_dTuple_dOps.v_firstOf dtb__876)) (B_dData_dTuple_dOps.v_secondOf dtb__876))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | _ -> failwith "DT: impossible branch"
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match ((((v_tryInline defs) dtb__874) args) st) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__877) -> ((((v_rw (fuel - 1)) defs) (B_dData_dTuple_dOps.v_firstOf dtb__877)) (B_dData_dTuple_dOps.v_secondOf dtb__877))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__878) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__879, dtb__880, dtb__881, dtb__882) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__883, dtb__884, dtb__885, dtb__886) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__887, dtb__888, dtb__889, dtb__890) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__891) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__892, dtb__893) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__894, dtb__895, dtb__896) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__897) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__898) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__899) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__900) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__901, dtb__902, dtb__903) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__904, dtb__905, dtb__906) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__907) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__908, dtb__909, dtb__910, dtb__911) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__912, dtb__913, dtb__914, dtb__915, dtb__916) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__917) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__918, dtb__919, dtb__920, dtb__921, dtb__922) -> (((((v_rwApp (fuel - 1)) defs) head) args) st)
  | _ -> failwith "DT: impossible branch"
))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__923, dtb__924, dtb__925, dtb__926) -> (((((v_mapList (fuel - 1)) (fun _heta0 -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__923, dtb__924, dtb__925, _heta0)))) defs) dtb__926) st)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__927, dtb__928, dtb__929, dtb__930) -> (let p = ((((v_rw (fuel - 1)) defs) dtb__927) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf p), dtb__928, dtb__929, dtb__930)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__931, dtb__932, dtb__933, dtb__934) -> (let b = ((((v_rw (fuel - 1)) defs) dtb__931) st) in (let f = ((((v_mapFieldsKeep (fuel - 1)) defs) dtb__933) (B_dData_dTuple_dOps.v_secondOf b)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf b), dtb__932, (B_dData_dTuple_dOps.v_firstOf f), dtb__934)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf f) }))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__935, dtb__936) -> (let p = ((((v_mapIrs (fuel - 1)) defs) dtb__936) st) in (let args1 = (B_dData_dTuple_dOps.v_firstOf p) in (let nd_uscrut8 = (v_splitIfArgs args1) in (match nd_uscrut8 with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__935, args1)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }
  | B_dData_dMaybe.C_Maybe_Just (dtb__937) -> (match dtb__937 with
  | { B_dData_dTuple.f_Tuple5_t5_u0 = dtb__938; B_dData_dTuple.f_Tuple5_t5_u1 = dtb__939; B_dData_dTuple.f_Tuple5_t5_u2 = dtb__940; B_dData_dTuple.f_Tuple5_t5_u3 = dtb__941; B_dData_dTuple.f_Tuple5_t5_u4 = dtb__942 } -> (if (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__935)) v_scalarArgSyms) then ((v_smallOtherArgs dtb__938) dtb__942) else false) then (let tApp = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__935, ((B_dData_dList.v_append dtb__938) ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__940, Core.C_List_Nil))) dtb__942)))) in (let eApp = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__935, ((B_dData_dList.v_append dtb__938) ((B_dData_dList.v_append (Core.C_List__x58__x58_ (dtb__941, Core.C_List_Nil))) dtb__942)))) in ((((v_rw (fuel - 1)) defs) (Vuna_dIr_dModel.C_Ir_IrIf (dtb__939, tApp, eApp))) (B_dData_dTuple_dOps.v_secondOf p)))) else { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__935, args1)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__943, dtb__944, dtb__945) -> (let p = ((((v_rw (fuel - 1)) defs) dtb__945) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__943, dtb__944, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__946) -> (let p = ((((v_rw (fuel - 1)) defs) dtb__946) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__947, dtb__948, dtb__949) -> (let s = ((((v_rw (fuel - 1)) defs) dtb__948) st) in (let b = ((((v_rw (fuel - 1)) defs) dtb__949) (B_dData_dTuple_dOps.v_secondOf s)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__947, (B_dData_dTuple_dOps.v_firstOf s), (B_dData_dTuple_dOps.v_firstOf b))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf b) }))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__950, dtb__951, dtb__952) -> (let p = ((((v_rw (fuel - 1)) defs) dtb__952) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__950, dtb__951, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__953, dtb__954, dtb__955) -> (let pc = ((((v_rw (fuel - 1)) defs) dtb__953) st) in (let pt = ((((v_rw (fuel - 1)) defs) dtb__954) (B_dData_dTuple_dOps.v_secondOf pc)) in (let pe = ((((v_rw (fuel - 1)) defs) dtb__955) (B_dData_dTuple_dOps.v_secondOf pt)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf pc), (B_dData_dTuple_dOps.v_firstOf pt), (B_dData_dTuple_dOps.v_firstOf pe))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pe) })))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__956, dtb__957, dtb__958, dtb__959) -> (let ps = ((((v_rw (fuel - 1)) defs) dtb__958) st) in (let pa = ((((v_mapAlts (fuel - 1)) defs) dtb__959) (B_dData_dTuple_dOps.v_secondOf ps)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__956, dtb__957, (B_dData_dTuple_dOps.v_firstOf ps), (B_dData_dTuple_dOps.v_firstOf pa))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pa) }))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__960, dtb__961, dtb__962, dtb__963, dtb__964) -> (let ps = ((((v_rw (fuel - 1)) defs) dtb__960) st) in (let pz = ((((v_mapAltMaybe (fuel - 1)) defs) dtb__962) (B_dData_dTuple_dOps.v_secondOf ps)) in (let psm = ((((v_mapAltMaybe (fuel - 1)) defs) dtb__963) (B_dData_dTuple_dOps.v_secondOf pz)) in (let pc = ((((v_mapAltMaybe (fuel - 1)) defs) dtb__964) (B_dData_dTuple_dOps.v_secondOf psm)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf ps), dtb__961, (B_dData_dTuple_dOps.v_firstOf pz), (B_dData_dTuple_dOps.v_firstOf psm), (B_dData_dTuple_dOps.v_firstOf pc))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pc) }))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__965) -> (((((v_mapList (fuel - 1)) (fun _heta0 -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (_heta0)))) defs) dtb__965) st)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__966, dtb__967, dtb__968, dtb__969, dtb__970) -> (let p = ((((v_rw (fuel - 1)) defs) dtb__970) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__966, dtb__967, dtb__968, dtb__969, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__971) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__972) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__973) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__974) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__975) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__976) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__977) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ir; B_dData_dTuple.f_Tuple2_t2_u1 = st }
  | _ -> failwith "DT: impossible branch"
))
# 280 "app/Vuna/Target/Native/Inline.vuna"
and v_rwApplied = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (head : Vuna_dIr_dModel.t_Ir) (rest : Vuna_dIr_dModel.t_Ir Core.t_List) (st : t_Inl) -> (let applied = (match head with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__978, dtb__979, dtb__980) -> (Vuna_dIr_dModel.C_Ir_IrIf (dtb__978, ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__979) rest), ((Vuna_dIr_dSynthetic.v_applyAllIr dtb__980) rest)))
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr head) rest)
) in ((((v_rw (fuel - 1)) defs) applied) st)))
# 301 "app/Vuna/Target/Native/Inline.vuna"
and v_rwApp = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (st : t_Inl) -> (let h = ((((v_rw (fuel - 1)) defs) head) st) in (let a = ((((v_mapIrs (fuel - 1)) defs) args) (B_dData_dTuple_dOps.v_secondOf h)) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf h)) (B_dData_dTuple_dOps.v_firstOf a)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf a) })))
# 308 "app/Vuna/Target/Native/Inline.vuna"
and v_mapList = (fun (fuel : int) (build : (Vuna_dIr_dModel.t_Ir Core.t_List) -> Vuna_dIr_dModel.t_Ir) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) (st : t_Inl) -> (let p = ((((v_mapIrs fuel) defs) xs) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = (build (B_dData_dTuple_dOps.v_firstOf p)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))
# 314 "app/Vuna/Target/Native/Inline.vuna"
and v_mapIrs = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : t_Inl) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__981, dtb__982) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__981, dtb__982)); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } else (let px = ((((v_rw (mc0 - 1)) mc1) dtb__981) mc3) in (let pr = ((((v_mapIrs (mc0 - 1)) mc1) dtb__982) (B_dData_dTuple_dOps.v_secondOf px)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf px), (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))
# 325 "app/Vuna/Target/Native/Inline.vuna"
and v_mapFieldsKeep = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc3 : t_Inl) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__983, dtb__984) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__983, dtb__984)); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } else (let pv = ((((v_rw (mc0 - 1)) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__983)) mc3) in (let pr = ((((v_mapFieldsKeep (mc0 - 1)) mc1) dtb__984) (B_dData_dTuple_dOps.v_secondOf pv)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__983); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf pv) }, (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))
# 336 "app/Vuna/Target/Native/Inline.vuna"
and v_mapAlt = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (alt : Vuna_dIr_dModel.t_IrAlt) (st : t_Inl) -> (let p = ((((v_rw (fuel - 1)) defs) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) st) in { B_dData_dTuple.f_Tuple2_t2_u0 = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf p) }; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) }))
# 342 "app/Vuna/Target/Native/Inline.vuna"
and v_mapAltMaybe = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) (mc3 : t_Inl) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__985) -> (let p = ((((v_mapAlt mc0) mc1) dtb__985) mc3) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))
# 349 "app/Vuna/Target/Native/Inline.vuna"
and v_mapAlts = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) (mc3 : t_Inl) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__986, dtb__987) -> (if (mc0 <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__986, dtb__987)); B_dData_dTuple.f_Tuple2_t2_u1 = mc3 } else (let pa = ((((v_mapAlt mc0) mc1) dtb__986) mc3) in (let pr = ((((v_mapAlts (mc0 - 1)) mc1) dtb__987) (B_dData_dTuple_dOps.v_secondOf pa)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf pa), (B_dData_dTuple_dOps.v_firstOf pr))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf pr) })))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc3 }
  | _ -> failwith "DT: impossible branch"
))

# 98 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineOne = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : t_Inl) (mc2 : Vuna_dIr_dModel.t_IrDef) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__988, dtb__989, dtb__990, dtb__991, dtb__992, dtb__993, dtb__994, dtb__995) -> (let started = { mc1 with f_Inl_inlFuel = (v_rwFuelOf dtb__992) } in (let p = ((((v_rw (v_rwFuelOf dtb__992)) mc0) dtb__992) started) in (let st2 = (B_dData_dTuple_dOps.v_secondOf p) in (let d2 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__988, dtb__989, dtb__990, dtb__991, (B_dData_dTuple_dOps.v_firstOf p), dtb__993, dtb__994, dtb__995)) in { st2 with f_Inl_inlOut = (Core.C_List__x58__x58_ (d2, (st2).f_Inl_inlOut)) }))))
  | _ -> failwith "DT: impossible branch"
))

# 71 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineDefs = (fun (recNames : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let tbl = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = d })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let arities = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_runtimeArityOfDef d) })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let oks = ((((B_dContainer_dHashMap.v_insertAll B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) ((B_dData_dList.v_map (fun (d : Vuna_dIr_dModel.t_IrDef) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName d); B_dData_dTuple.f_Tuple2_t2_u1 = (v_inlinableBodyOfDef d) })) defs)) (((B_dContainer_dHashMap.v_fromList B_dData_dString.v_Hashable_u6a959e8f52297980_uCore_x36_46_x36_String) B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String) Core.C_List_Nil)) in (let st = (((B_dData_dList.v_foldl (fun (s : t_Inl) (d : Vuna_dIr_dModel.t_IrDef) -> (((v_inlineOne defs) s) d))) { f_Inl_inlUsed = 0; f_Inl_inlCount = 0; f_Inl_inlRec = recNames; f_Inl_inlNext = 10000; f_Inl_inlOut = Core.C_List_Nil; f_Inl_inlDefs = tbl; f_Inl_inlArity = arities; f_Inl_inlOk = oks; f_Inl_inlNodes = 0; f_Inl_inlHits = 0; f_Inl_inlFuel = 0 }) defs) in (let _u = (((Base_dCompilerObs.v_obsCountAt 3) "native.inline.nodes") (st).f_Inl_inlNodes) in (let _u = (((Base_dCompilerObs.v_obsCountAt 3) "native.inline.hits") (st).f_Inl_inlHits) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse (st).f_Inl_inlOut); B_dData_dTuple.f_Tuple2_t2_u1 = ((st).f_Inl_inlCount > 0) })))))))

# 1372 "app/Vuna/Target/Native/Inline.vuna"
let rec v_sameCond = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__996, dtb__997) -> (match dtb__997 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__998, dtb__999) -> (match dtb__999 with
  | Core.C_List_Nil -> ((Vuna_dIr_dSym.v_irRtSymText dtb__996) = (Vuna_dIr_dSym.v_irRtSymText dtb__998))
  | _ -> false
)
  | _ -> false
)
  | Core.C_List__x58__x58_ (dtb__1000, dtb__1001) -> (match dtb__1001 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1002, dtb__1003) -> (match dtb__1003 with
  | Core.C_List__x58__x58_ (dtb__1004, dtb__1005) -> (match dtb__1005 with
  | Core.C_List_Nil -> (if ((Vuna_dIr_dSym.v_irRtSymText dtb__996) = (Vuna_dIr_dSym.v_irRtSymText dtb__1002)) then ((v_sameCond dtb__1000) dtb__1004) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | Core.C_List__x58__x58_ (dtb__1006, dtb__1007) -> (match dtb__1007 with
  | Core.C_List_Nil -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1008, dtb__1009) -> (match dtb__1009 with
  | Core.C_List__x58__x58_ (dtb__1010, dtb__1011) -> (match dtb__1011 with
  | Core.C_List__x58__x58_ (dtb__1012, dtb__1013) -> (match dtb__1013 with
  | Core.C_List_Nil -> (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__996) = (Vuna_dIr_dSym.v_irRtSymText dtb__1008)) then ((v_sameCond dtb__1000) dtb__1010) else false) then ((v_sameCond dtb__1006) dtb__1012) else false)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1014) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1015) -> (((Core.v__x61__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) dtb__1014) dtb__1015)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1016) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1017) -> (dtb__1016 = dtb__1017)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1018) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1019) -> ((Vuna_dIr_dModel.v_sameBinderId dtb__1018) dtb__1019)
  | _ -> false
)
  | _ -> false
))

# 1342 "app/Vuna/Target/Native/Inline.vuna"
let v_mergeThen = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1020) -> (match dtb__1020 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1021, dtb__1022, dtb__1023) -> (if ((v_sameCond mc0) dtb__1021) then (Vuna_dIr_dModel.C_Ir_IrIf (mc0, (Vuna_dIr_dModel.C_Ir_IrTail (dtb__1022)), mc2)) else (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, mc2)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, mc2))
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1024, dtb__1025, dtb__1026) -> (if ((v_sameCond mc0) dtb__1024) then (Vuna_dIr_dModel.C_Ir_IrIf (mc0, dtb__1025, mc2)) else (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, mc2)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, mc2))
))

# 1336 "app/Vuna/Target/Native/Inline.vuna"
let v_mergeIf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1027) -> (match dtb__1027 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1028, dtb__1029, dtb__1030) -> (if ((v_sameCond mc0) dtb__1028) then (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, (Vuna_dIr_dModel.C_Ir_IrTail (dtb__1030)))) else (((v_mergeThen mc0) mc1) mc2))
  | _ -> (((v_mergeThen mc0) mc1) mc2)
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1031, dtb__1032, dtb__1033) -> (if ((v_sameCond mc0) dtb__1031) then (Vuna_dIr_dModel.C_Ir_IrIf (mc0, mc1, dtb__1033)) else (((v_mergeThen mc0) mc1) mc2))
  | _ -> (((v_mergeThen mc0) mc1) mc2)
))

# 1293 "app/Vuna/Target/Native/Inline.vuna"
let rec v_simplifyIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1034) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map v_simplifyIr) dtb__1034)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, dtb__1036) -> (match dtb__1035 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__1037) -> (match dtb__1037 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtMul -> (match dtb__1036 with
  | Core.C_List__x58__x58_ (dtb__1038, dtb__1039) -> (match dtb__1039 with
  | Core.C_List__x58__x58_ (dtb__1040, dtb__1041) -> (match dtb__1041 with
  | Core.C_List_Nil -> ((v_foldMul (v_simplifyIr dtb__1038)) (v_simplifyIr dtb__1040))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtSub -> (match dtb__1036 with
  | Core.C_List__x58__x58_ (dtb__1042, dtb__1043) -> (match dtb__1043 with
  | Core.C_List__x58__x58_ (dtb__1044, dtb__1045) -> (match dtb__1045 with
  | Core.C_List_Nil -> ((v_foldSub (v_simplifyIr dtb__1042)) (v_simplifyIr dtb__1044))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtAdd -> (match dtb__1036 with
  | Core.C_List__x58__x58_ (dtb__1046, dtb__1047) -> (match dtb__1047 with
  | Core.C_List__x58__x58_ (dtb__1048, dtb__1049) -> (match dtb__1049 with
  | Core.C_List_Nil -> ((v_foldAdd (v_simplifyIr dtb__1046)) (v_simplifyIr dtb__1048))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatToInt -> (match dtb__1036 with
  | Core.C_List__x58__x58_ (dtb__1050, dtb__1051) -> (match dtb__1050 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1052) -> (match dtb__1051 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrInt (dtb__1052))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtNatFromInt -> (match dtb__1036 with
  | Core.C_List__x58__x58_ (dtb__1053, dtb__1054) -> (match dtb__1053 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1055) -> (match dtb__1054 with
  | Core.C_List_Nil -> (Vuna_dIr_dModel.C_Ir_IrInt ((if (dtb__1055 < 0) then 0 else dtb__1055)))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1035, ((B_dData_dList.v_map v_simplifyIr) dtb__1036)))
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1056, dtb__1057, dtb__1058) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1056, (v_simplifyIr dtb__1057), (v_simplifyIr dtb__1058)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1059, dtb__1060, dtb__1061, dtb__1062, dtb__1063) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((v_simplifyIr dtb__1059), dtb__1060, (v_simplifyAltM dtb__1061), (v_simplifyAltM dtb__1062), (v_simplifyAltM dtb__1063)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1064, dtb__1065, dtb__1066, dtb__1067) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1064, dtb__1065, (v_simplifyIr dtb__1066), ((B_dData_dList.v_map v_simplifyAlt) dtb__1067)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1068, dtb__1069, dtb__1070) -> (let c2 = (v_simplifyIr dtb__1068) in (let t2 = (v_simplifyIr dtb__1069) in (let e2 = (v_simplifyIr dtb__1070) in (if (v_pureCond c2) then (((v_mergeIf c2) t2) e2) else (Vuna_dIr_dModel.C_Ir_IrIf (c2, t2, e2))))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1071, dtb__1072, dtb__1073) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1071, dtb__1072, (v_simplifyIr dtb__1073)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1074, dtb__1075, dtb__1076) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1074, (v_simplifyIr dtb__1075), (v_simplifyIr dtb__1076)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1077, dtb__1078, dtb__1079) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1077, dtb__1078, (v_simplifyIr dtb__1079)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1080) -> (Vuna_dIr_dModel.C_Ir_IrTail ((v_simplifyTail dtb__1080)))
  | _ -> mc0
))
# 1347 "app/Vuna/Target/Native/Inline.vuna"
and v_simplifyTail = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (match (v_simplifyIr ir) with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1081, dtb__1082, dtb__1083) -> (((v_mergeIf dtb__1081) dtb__1082) dtb__1083)
  | dtb__1084 -> dtb__1084
))
# 1353 "app/Vuna/Target/Native/Inline.vuna"
and v_simplifyAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (v_simplifyIr (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 1356 "app/Vuna/Target/Native/Inline.vuna"
and v_simplifyAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1085) -> (B_dData_dMaybe.C_Maybe_Just ((v_simplifyAlt dtb__1085)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1289 "app/Vuna/Target/Native/Inline.vuna"
let v_simplifyDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1086, dtb__1087, dtb__1088, dtb__1089, dtb__1090, dtb__1091, dtb__1092, dtb__1093) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1086, dtb__1087, dtb__1088, dtb__1089, (v_simplifyIr dtb__1090), dtb__1091, dtb__1092, dtb__1093))
  | _ -> failwith "DT: impossible branch"
))

# 1286 "app/Vuna/Target/Native/Inline.vuna"
let v_simplifyDefs = (B_dData_dList.v_map v_simplifyDef)

# 1442 "app/Vuna/Target/Native/Inline.vuna"
let v_isFloatBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy Core.C_List_Nil) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dIr_dKinds.C_IrKind_KFloat -> true
  | _ -> false
))

# 1448 "app/Vuna/Target/Native/Inline.vuna"
let v_isIntBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (match ((Vuna_dIr_dKinds.v_irKindOfTy Core.C_List_Nil) (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy) with
  | Vuna_dIr_dKinds.C_IrKind_KInt -> true
  | _ -> false
))

# 1489 "app/Vuna/Target/Native/Inline.vuna"
let v_isFloatBinSym = (fun (sym : string) -> (if (if (if (sym = "bi_add_float") then true else (sym = "bi_sub_float")) then true else (sym = "bi_mul_float")) then true else (sym = "bi_div_float")))

# 1493 "app/Vuna/Target/Native/Inline.vuna"
let rec v_isIntAtom = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1094, dtb__1095, dtb__1096) -> (v_isIntAtom dtb__1096)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1097) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1098) -> (v_isIntBinder dtb__1098)
  | _ -> false
))

# 1456 "app/Vuna/Target/Native/Inline.vuna"
let rec v_isTotalFloat = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1099, dtb__1100, dtb__1101) -> (match dtb__1100 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1102) -> ((v_isTotalFloatGlobal dtb__1102) dtb__1101)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1103, dtb__1104) -> ((v_isTotalFloatApp (Vuna_dIr_dSym.v_irRtSymText dtb__1103)) dtb__1104)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1105, dtb__1106, dtb__1107) -> (v_isTotalFloat dtb__1107)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1108) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1109) -> (v_isFloatBinder dtb__1109)
  | _ -> false
))
# 1464 "app/Vuna/Target/Native/Inline.vuna"
and v_isTotalFloatApp = (fun (sym : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isFloatBinSym sym) then (v_allTotalFloat args) else (let nd_uscrut2 = args in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__1110, dtb__1111) -> (match dtb__1111 with
  | Core.C_List_Nil -> ((v_isTotalFloatLeaf sym) dtb__1110)
  | _ -> false
)
  | _ -> false
))))
# 1473 "app/Vuna/Target/Native/Inline.vuna"
and v_isTotalFloatGlobal = (fun (name : string) (a : Vuna_dIr_dModel.t_Ir) -> (if (if (name = "Base.Data.Float.sqrt") then true else (name = "Base.Data.Float.abs")) then (v_isTotalFloat a) else (if (name = "Base.Data.Float.intToFloat") then (v_isIntAtom a) else false)))
# 1479 "app/Vuna/Target/Native/Inline.vuna"
and v_isTotalFloatLeaf = (fun (sym : string) (a : Vuna_dIr_dModel.t_Ir) -> (if (if (sym = "floatSqrt") then true else (sym = "floatAbs")) then (v_isTotalFloat a) else (if (sym = "floatFromInt") then (v_isIntAtom a) else false)))
# 1485 "app/Vuna/Target/Native/Inline.vuna"
and v_allTotalFloat = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1112, dtb__1113) -> (if (v_isTotalFloat dtb__1112) then (v_allTotalFloat dtb__1113) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1499 "app/Vuna/Target/Native/Inline.vuna"
let rec v_usesAny = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1114, dtb__1115, dtb__1116, dtb__1117, dtb__1118) -> ((v_usesAny mc0) dtb__1118)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1119) -> ((v_usesAnyList mc0) dtb__1119)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1120, dtb__1121, dtb__1122, dtb__1123, dtb__1124) -> (((((v_usesAny mc0) dtb__1120) + ((v_usesAnyAltM mc0) dtb__1122)) + ((v_usesAnyAltM mc0) dtb__1123)) + ((v_usesAnyAltM mc0) dtb__1124))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1125, dtb__1126, dtb__1127, dtb__1128) -> (((v_usesAny mc0) dtb__1127) + ((v_usesAnyAlts mc0) dtb__1128))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1129, dtb__1130, dtb__1131) -> ((((v_usesAny mc0) dtb__1129) + ((v_usesAny mc0) dtb__1130)) + ((v_usesAny mc0) dtb__1131))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1132) -> ((v_usesAny mc0) dtb__1132)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1133, dtb__1134, dtb__1135) -> (((v_usesAny mc0) dtb__1134) + ((v_usesAny mc0) dtb__1135))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1136, dtb__1137, dtb__1138) -> ((v_usesAny mc0) dtb__1138)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1139, dtb__1140, dtb__1141) -> (((v_usesAny mc0) dtb__1140) + ((v_usesAny mc0) dtb__1141))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1142, dtb__1143, dtb__1144) -> ((v_usesAny mc0) dtb__1144)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1145, dtb__1146) -> ((v_usesAnyList mc0) dtb__1146)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1147, dtb__1148, dtb__1149, dtb__1150) -> (((v_usesAny mc0) dtb__1147) + ((v_usesAnyList mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__1149)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1151, dtb__1152, dtb__1153, dtb__1154) -> ((v_usesAny mc0) dtb__1151)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1155, dtb__1156, dtb__1157, dtb__1158) -> ((v_usesAnyList mc0) dtb__1158)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1159) -> (if ((dtb__1159).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then 1 else 0)
  | _ -> 0
))
# 1518 "app/Vuna/Target/Native/Inline.vuna"
and v_usesAnyList = (fun (id : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (x : Vuna_dIr_dModel.t_Ir) -> (acc + ((v_usesAny id) x)))) 0) xs))
# 1521 "app/Vuna/Target/Native/Inline.vuna"
and v_usesAnyAlts = (fun (id : int) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (acc + ((v_usesAnyAlt id) a)))) 0) xs))
# 1524 "app/Vuna/Target/Native/Inline.vuna"
and v_usesAnyAlt = (fun (id : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> ((v_usesAny id) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 1527 "app/Vuna/Target/Native/Inline.vuna"
and v_usesAnyAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1160) -> (match dtb__1160 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__1161; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__1162; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__1163 } -> ((v_usesAny mc0) dtb__1163)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1533 "app/Vuna/Target/Native/Inline.vuna"
let rec v_usesOutsideLams = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1164, dtb__1165, dtb__1166, dtb__1167, dtb__1168) -> ((v_usesOutsideLams mc0) dtb__1168)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1169) -> ((v_usesOutsideList mc0) dtb__1169)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1170, dtb__1171, dtb__1172, dtb__1173, dtb__1174) -> (((((v_usesOutsideLams mc0) dtb__1170) + ((v_usesOutsideAltM mc0) dtb__1172)) + ((v_usesOutsideAltM mc0) dtb__1173)) + ((v_usesOutsideAltM mc0) dtb__1174))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1175, dtb__1176, dtb__1177, dtb__1178) -> (((v_usesOutsideLams mc0) dtb__1177) + ((v_usesOutsideAlts mc0) dtb__1178))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1179, dtb__1180, dtb__1181) -> ((((v_usesOutsideLams mc0) dtb__1179) + ((v_usesOutsideLams mc0) dtb__1180)) + ((v_usesOutsideLams mc0) dtb__1181))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1182) -> ((v_usesOutsideLams mc0) dtb__1182)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1183, dtb__1184, dtb__1185) -> (((v_usesOutsideLams mc0) dtb__1184) + ((v_usesOutsideLams mc0) dtb__1185))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1186, dtb__1187, dtb__1188) -> (((v_usesOutsideLams mc0) dtb__1187) + ((v_usesOutsideLams mc0) dtb__1188))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1189, dtb__1190, dtb__1191) -> ((v_usesOutsideLams mc0) dtb__1191)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1192, dtb__1193) -> ((v_usesOutsideList mc0) dtb__1193)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1194, dtb__1195, dtb__1196, dtb__1197) -> (((v_usesOutsideLams mc0) dtb__1194) + ((v_usesOutsideList mc0) ((B_dData_dList.v_map B_dData_dTuple_dOps.v_secondOf) dtb__1196)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1198, dtb__1199, dtb__1200, dtb__1201) -> ((v_usesOutsideLams mc0) dtb__1198)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1202, dtb__1203, dtb__1204, dtb__1205) -> ((v_usesOutsideList mc0) dtb__1205)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1206, dtb__1207, dtb__1208) -> 0
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1209) -> (if ((dtb__1209).Vuna_dIr_dModel.f_IrBinder_irBinderId = mc0) then 1 else 0)
  | _ -> 0
))
# 1553 "app/Vuna/Target/Native/Inline.vuna"
and v_usesOutsideList = (fun (id : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (x : Vuna_dIr_dModel.t_Ir) -> (acc + ((v_usesOutsideLams id) x)))) 0) xs))
# 1556 "app/Vuna/Target/Native/Inline.vuna"
and v_usesOutsideAlts = (fun (id : int) (xs : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : int) (a : Vuna_dIr_dModel.t_IrAlt) -> (acc + ((v_usesOutsideAlt id) a)))) 0) xs))
# 1559 "app/Vuna/Target/Native/Inline.vuna"
and v_usesOutsideAlt = (fun (id : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> ((v_usesOutsideLams id) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody))
# 1562 "app/Vuna/Target/Native/Inline.vuna"
and v_usesOutsideAltM = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1210) -> (match dtb__1210 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__1211; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__1212; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__1213 } -> ((v_usesOutsideLams mc0) dtb__1213)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1398 "app/Vuna/Target/Native/Inline.vuna"
let rec v_floatLetsIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1214, dtb__1215, dtb__1216, dtb__1217, dtb__1218) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1214, dtb__1215, dtb__1216, dtb__1217, (v_floatLetsIr dtb__1218)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1219) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map v_floatLetsIr) dtb__1219)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1220, dtb__1221, dtb__1222, dtb__1223, dtb__1224) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((v_floatLetsIr dtb__1220), dtb__1221, (v_floatLetsAltM dtb__1222), (v_floatLetsAltM dtb__1223), (v_floatLetsAltM dtb__1224)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1225, dtb__1226, dtb__1227, dtb__1228) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1225, dtb__1226, (v_floatLetsIr dtb__1227), ((B_dData_dList.v_map v_floatLetsAlt) dtb__1228)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1229, dtb__1230, dtb__1231) -> (Vuna_dIr_dModel.C_Ir_IrIf ((v_floatLetsIr dtb__1229), (v_floatLetsIr dtb__1230), (v_floatLetsIr dtb__1231)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1232) -> (Vuna_dIr_dModel.C_Ir_IrTail ((v_floatLetsIr dtb__1232)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1233, dtb__1234, dtb__1235) -> (match dtb__1234 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1236, dtb__1237, dtb__1238) -> (match dtb__1236 with
  | Core.C_List__x58__x58_ (dtb__1239, dtb__1240) -> (match dtb__1240 with
  | Core.C_List_Nil -> (let a2 = (v_floatLetsIr dtb__1235) in (let body2 = (v_floatLetsIr dtb__1238) in (let id = (dtb__1239).Vuna_dIr_dModel.f_IrBinder_irBinderId in (if (if (if (v_isTotalFloat a2) then (((v_usesAny id) body2) = 1) else false) then (((v_usesOutsideLams id) body2) = 1) else false) then (Vuna_dIr_dTailMark.v_stripTail ((v_inlineBody (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = id; B_dData_dTuple.f_Tuple2_t2_u1 = a2 }, Core.C_List_Nil))) body2)) else (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1233, (Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (dtb__1239, Core.C_List_Nil)), dtb__1237, body2)), a2))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1233, (v_floatLetsIr dtb__1234), (v_floatLetsIr dtb__1235)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1233, (v_floatLetsIr dtb__1234), (v_floatLetsIr dtb__1235)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1233, (v_floatLetsIr dtb__1234), (v_floatLetsIr dtb__1235)))
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1241, dtb__1242, dtb__1243) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1241, dtb__1242, (v_floatLetsIr dtb__1243)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1244, dtb__1245, dtb__1246) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1244, dtb__1245, (v_floatLetsIr dtb__1246)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1247, dtb__1248) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1247, ((B_dData_dList.v_map v_floatLetsIr) dtb__1248)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1249, dtb__1250, dtb__1251, dtb__1252) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((v_floatLetsIr dtb__1249), dtb__1250, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_floatLetsIr (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__1251), dtb__1252))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1253, dtb__1254, dtb__1255, dtb__1256) -> (Vuna_dIr_dModel.C_Ir_IrProj ((v_floatLetsIr dtb__1253), dtb__1254, dtb__1255, dtb__1256))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1257, dtb__1258, dtb__1259, dtb__1260) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1257, dtb__1258, dtb__1259, ((B_dData_dList.v_map v_floatLetsIr) dtb__1260)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1261, dtb__1262, dtb__1263) -> (match dtb__1261 with
  | Core.C_List__x58__x58_ (dtb__1264, dtb__1265) -> (match dtb__1265 with
  | Core.C_List_Nil -> (let scrut2 = (v_floatLetsIr dtb__1262) in (let body2 = (v_floatLetsIr dtb__1263) in (let id = (dtb__1264).Vuna_dIr_dModel.f_IrBinder_irBinderId in (if (if (if (v_isTotalFloat scrut2) then (((v_usesAny id) body2) = 1) else false) then (((v_usesOutsideLams id) body2) = 1) else false) then ((v_inlineBody (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = id; B_dData_dTuple.f_Tuple2_t2_u1 = scrut2 }, Core.C_List_Nil))) body2) else (Vuna_dIr_dModel.C_Ir_IrLet ((Core.C_List__x58__x58_ (dtb__1264, Core.C_List_Nil)), scrut2, body2))))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1261, (v_floatLetsIr dtb__1262), (v_floatLetsIr dtb__1263)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1261, (v_floatLetsIr dtb__1262), (v_floatLetsIr dtb__1263)))
)
  | _ -> mc0
))
# 1435 "app/Vuna/Target/Native/Inline.vuna"
and v_floatLetsAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (v_floatLetsIr (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 1438 "app/Vuna/Target/Native/Inline.vuna"
and v_floatLetsAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1266) -> (B_dData_dMaybe.C_Maybe_Just ((v_floatLetsAlt dtb__1266)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1394 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineFloatLetsDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1267, dtb__1268, dtb__1269, dtb__1270, dtb__1271, dtb__1272, dtb__1273, dtb__1274) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1267, dtb__1268, dtb__1269, dtb__1270, (v_floatLetsIr dtb__1271), dtb__1272, dtb__1273, dtb__1274))
  | _ -> failwith "DT: impossible branch"
))

# 1391 "app/Vuna/Target/Native/Inline.vuna"
let v_inlineFloatLetsDefs = (B_dData_dList.v_map v_inlineFloatLetsDef)

# 1665 "app/Vuna/Target/Native/Inline.vuna"
let rec v_sameArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1275, dtb__1276, dtb__1277) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1278, dtb__1279, dtb__1280) -> (if (if ((v_sameArg dtb__1275) dtb__1278) then ((v_sameArg dtb__1276) dtb__1279) else false) then ((v_sameArg dtb__1277) dtb__1280) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1281, dtb__1282, dtb__1283) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1284, dtb__1285, dtb__1286) -> ((v_sameArg dtb__1283) dtb__1286)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1287, dtb__1288) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1289, dtb__1290) -> (if ((Vuna_dIr_dSym.v_irRtSymText dtb__1287) = (Vuna_dIr_dSym.v_irRtSymText dtb__1289)) then ((v_sameArgs dtb__1288) dtb__1290) else false)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1291) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1292) -> (dtb__1291 = dtb__1292)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1293) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__1294) -> ((Vuna_dIr_dSym.v_irRtSymText dtb__1293) = (Vuna_dIr_dSym.v_irRtSymText dtb__1294))
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1295) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1296) -> (dtb__1295 = dtb__1296)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1297) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1298) -> (dtb__1297 = dtb__1298)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1299) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1300) -> (((Core.v__x61__x61_ B_dClass_dEq.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_Bool) dtb__1299) dtb__1300)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1301) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1302) -> (dtb__1301 = dtb__1302)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1303) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1304) -> ((dtb__1303).Vuna_dIr_dModel.f_IrBinder_irBinderId = (dtb__1304).Vuna_dIr_dModel.f_IrBinder_irBinderId)
  | _ -> false
)
  | _ -> false
))
# 1678 "app/Vuna/Target/Native/Inline.vuna"
and v_sameArgs = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1305, dtb__1306) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1307, dtb__1308) -> (if ((v_sameArg dtb__1305) dtb__1307) then ((v_sameArgs dtb__1306) dtb__1308) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 1655 "app/Vuna/Target/Native/Inline.vuna"
let v_factorArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : int) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1309, dtb__1310) -> (match dtb__1310 with
  | Core.C_List__x58__x58_ (dtb__1311, dtb__1312) -> (match dtb__1312 with
  | Core.C_List__x58__x58_ (dtb__1313, dtb__1314) -> (match dtb__1313 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1315) -> (match dtb__1314 with
  | Core.C_List_Nil -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1316, dtb__1317) -> (match dtb__1317 with
  | Core.C_List__x58__x58_ (dtb__1318, dtb__1319) -> (match dtb__1319 with
  | Core.C_List__x58__x58_ (dtb__1320, dtb__1321) -> (match dtb__1320 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1322) -> (match dtb__1321 with
  | Core.C_List_Nil -> (if (if (if ((Vuna_dIr_dSym.v_irRtSymText dtb__1309) = (Vuna_dIr_dSym.v_irRtSymText dtb__1316)) then (if ((Vuna_dIr_dSym.v_irRtSymText dtb__1309) = "+") then true else ((Vuna_dIr_dSym.v_irRtSymText dtb__1309) = "-")) else false) then ((v_sameArg dtb__1311) dtb__1318) else false) then (let sel = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (Vuna_dIr_dSynthetic.v_backendBinderId (700 + mc3)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("sel")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyInt)) } in (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = { B_dData_dTuple.f_Tuple2_t2_u0 = sel; B_dData_dTuple.f_Tuple2_t2_u1 = (Vuna_dIr_dModel.C_Ir_IrIf (mc0, (Vuna_dIr_dModel.C_Ir_IrInt (dtb__1315)), (Vuna_dIr_dModel.C_Ir_IrInt (dtb__1322)))) }; B_dData_dTuple.f_Tuple3_t3_u1 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1309, (Core.C_List__x58__x58_ (dtb__1311, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (sel)), Core.C_List_Nil)))))); B_dData_dTuple.f_Tuple3_t3_u2 = (mc3 + 1) }))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1640 "app/Vuna/Target/Native/Inline.vuna"
let rec v_mergeArgsGo = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc3 : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc4 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc5 : int) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1323, dtb__1324) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1325, dtb__1326) -> (if ((v_sameArg dtb__1323) dtb__1325) then ((((((v_mergeArgsGo mc0) dtb__1324) dtb__1326) mc3) (Core.C_List__x58__x58_ (dtb__1323, mc4))) mc5) else (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1327) -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Nothing -> (let nd_uscrut13 = ((((v_factorArg mc0) dtb__1323) dtb__1325) mc5) in (match nd_uscrut13 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1328) -> (match dtb__1328 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1329; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1330; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1331 } -> ((((((v_mergeArgsGo mc0) dtb__1324) dtb__1326) (B_dData_dMaybe.C_Maybe_Just (dtb__1329))) (Core.C_List__x58__x58_ (dtb__1330, mc4))) dtb__1331)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Core.C_List_Nil -> (match mc2 with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = (B_dData_dList.v_reverse mc4); B_dData_dTuple.f_Tuple3_t3_u1 = mc3; B_dData_dTuple.f_Tuple3_t3_u2 = mc5 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))

# 1637 "app/Vuna/Target/Native/Inline.vuna"
let v_mergeArgs = (fun (c : Vuna_dIr_dModel.t_Ir) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) (ys : Vuna_dIr_dModel.t_Ir Core.t_List) (bind : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (k : int) -> ((((((v_mergeArgsGo c) xs) ys) bind) Core.C_List_Nil) k))

# 1616 "app/Vuna/Target/Native/Inline.vuna"
let v_tryMergeTail = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : int) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1332) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1333) -> (let nd_uscrut6 = (Vuna_dIr_dAnalysis.v_flattenApp dtb__1332) in (match nd_uscrut6 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1334; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1335 } -> (match dtb__1334 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1336) -> (let nd_uscrut12 = (Vuna_dIr_dAnalysis.v_flattenApp dtb__1333) in (match nd_uscrut12 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1337; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1338 } -> (match dtb__1337 with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1339) -> (if (if (dtb__1336 = dtb__1339) then ((B_dData_dList.v_length dtb__1335) = (B_dData_dList.v_length dtb__1338)) else false) then (let nd_uscrut18 = (((((v_mergeArgs mc0) dtb__1335) dtb__1338) B_dData_dMaybe.C_Maybe_Nothing) mc3) in (match nd_uscrut18 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1340) -> (match dtb__1340 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1341; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1342; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1343 } -> (let call = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__1336))) dtb__1341) in (let nd_uscrut28 = dtb__1342 in (match nd_uscrut28 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1344) -> (match dtb__1344 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1345; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1346 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet ((Core.C_List__x58__x58_ (dtb__1345, Core.C_List_Nil)), dtb__1346, (Vuna_dIr_dModel.C_Ir_IrTail (call)))); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1343 }))
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail (call)); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1343 }))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 1597 "app/Vuna/Target/Native/Inline.vuna"
let rec v_mergeTailIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : int) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1347, dtb__1348, dtb__1349) -> (match ((((v_tryMergeTail dtb__1347) dtb__1348) dtb__1349) mc1) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1350) -> dtb__1350
  | B_dData_dMaybe.C_Maybe_Nothing -> (let p = ((v_mergeTailIr dtb__1348) mc1) in (let q = ((v_mergeTailIr dtb__1349) (B_dData_dTuple_dOps.v_secondOf p)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf (dtb__1347, (B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1351) -> (let p = ((v_mergeTailIr dtb__1351) mc1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1352, dtb__1353, dtb__1354) -> (let p = ((v_mergeTailIr dtb__1354) mc1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1352, dtb__1353, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
))

# 1591 "app/Vuna/Target/Native/Inline.vuna"
let v_mergeTailDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) (mc1 : int) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1355, dtb__1356, dtb__1357, dtb__1358, dtb__1359, dtb__1360, dtb__1361, dtb__1362) -> (let p = ((v_mergeTailIr dtb__1359) mc1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1355, dtb__1356, dtb__1357, dtb__1358, (B_dData_dTuple_dOps.v_firstOf p), dtb__1360, dtb__1361, dtb__1362)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))

# 1583 "app/Vuna/Target/Native/Inline.vuna"
let rec v_mergeDefsGo = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1363, dtb__1364) -> (let p = ((v_mergeTailDef dtb__1363) mc1) in (let q = ((v_mergeDefsGo dtb__1364) (B_dData_dTuple_dOps.v_secondOf p)) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1580 "app/Vuna/Target/Native/Inline.vuna"
let v_mergeTailIfs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dTuple_dOps.v_firstOf ((v_mergeDefsGo defs) 0)))

# 1738 "app/Vuna/Target/Native/Inline.vuna"
let rec v_firstLetArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1365, dtb__1366) -> (match dtb__1365 with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1367, dtb__1368, dtb__1369) -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1367; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1368; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__1369, dtb__1366)) }))
  | _ -> (let nd_uscrut4 = (v_firstLetArg dtb__1366) in (match nd_uscrut4 with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__1370) -> (match dtb__1370 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1371; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1372; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1373 } -> (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1371; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1372; B_dData_dTuple.f_Tuple3_t3_u2 = (Core.C_List__x58__x58_ (dtb__1365, dtb__1373)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1729 "app/Vuna/Target/Native/Inline.vuna"
let rec v_floatRtGo = (fun (fuel : int) (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, args)) else (let nd_uscrut3 = (v_firstLetArg args) in (match nd_uscrut3 with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Vuna_dIr_dModel.C_Ir_IrRtApp (sym, args))
  | B_dData_dMaybe.C_Maybe_Just (dtb__1374) -> (match dtb__1374 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__1375; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__1376; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__1377 } -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1375, dtb__1376, (((v_floatRtGo (fuel - 1)) sym) dtb__1377)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1726 "app/Vuna/Target/Native/Inline.vuna"
let v_floatRtApp = (fun (sym : Vuna_dIr_dSym.t_IrRtSym) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (((v_floatRtGo ((v_irSizeList args) + 1)) sym) args))

# 1751 "app/Vuna/Target/Native/Inline.vuna"
let rec v_floatArgsGo = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1378, dtb__1379) -> (match dtb__1378 with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1380, dtb__1381, dtb__1382) -> (let p = ((v_floatArgsGo dtb__1379) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1380; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1381 }, mc1))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__1382, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> (let p = ((v_floatArgsGo dtb__1379) mc1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ (dtb__1378, (B_dData_dTuple_dOps.v_firstOf p))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1748 "app/Vuna/Target/Native/Inline.vuna"
let v_floatArgsLift = (fun (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> ((v_floatArgsGo xs) Core.C_List_Nil))

# 1764 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_wrapLetsIr = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1383, dtb__1384) -> (Vuna_dIr_dModel.C_Ir_IrLet ((B_dData_dTuple_dOps.v_firstOf dtb__1383), (B_dData_dTuple_dOps.v_secondOf dtb__1383), ((v_wrapLetsIr dtb__1384) mc1)))
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 1768 "app/Vuna/Target/Native/Inline.vuna"
let v_floatCtor = (fun (fam : string) (ctor : string) (ty : Vuna_dIr_dModel.t_IrTy Core.t_List B_dData_dMaybe.t_Maybe) (p : (Vuna_dIr_dModel.t_Ir Core.t_List, (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> ((v_wrapLetsIr (B_dData_dTuple_dOps.v_secondOf p)) (Vuna_dIr_dModel.C_Ir_IrCtor (fam, ctor, ty, (B_dData_dTuple_dOps.v_firstOf p)))))

# 1771 "app/Vuna/Target/Native/Inline.vuna"
let v_floatArgsConcat = (fun (p : (Vuna_dIr_dModel.t_Ir Core.t_List, (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2) -> ((v_wrapLetsIr (B_dData_dTuple_dOps.v_secondOf p)) (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf p)))))

# 1777 "app/Vuna/Target/Native/Inline.vuna"
let rec v_floatFieldsGo = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (Vuna_dIr_dModel.t_IrBinder Core.t_List, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1385, dtb__1386) -> (match (B_dData_dTuple_dOps.v_secondOf dtb__1385) with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1387, dtb__1388, dtb__1389) -> (let q = ((v_floatFieldsGo dtb__1386) (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1387; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1388 }, mc1))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1385); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1389 }, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | _ -> (let q = ((v_floatFieldsGo dtb__1386) mc1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1385); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__1385) }, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1774 "app/Vuna/Target/Native/Inline.vuna"
let v_floatFieldsLift = (fun (fields : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> ((v_floatFieldsGo fields) Core.C_List_Nil))

# 1696 "app/Vuna/Target/Native/Inline.vuna"
let rec v_floatIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1390, dtb__1391, dtb__1392) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1390, dtb__1391, (v_floatIr dtb__1392)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1393) -> (v_floatArgsConcat (v_floatArgsLift dtb__1393))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1394) -> (Vuna_dIr_dModel.C_Ir_IrTail ((v_floatIr dtb__1394)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1395, dtb__1396, dtb__1397) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1395, dtb__1396, (v_floatIr dtb__1397)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1398, dtb__1399, dtb__1400, dtb__1401) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((v_floatIr dtb__1398), dtb__1399, (B_dData_dTuple_dOps.v_firstOf (v_floatFieldsLift dtb__1400)), dtb__1401))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1402, dtb__1403, dtb__1404, dtb__1405) -> (Vuna_dIr_dModel.C_Ir_IrProj ((v_floatIr dtb__1402), dtb__1403, dtb__1404, dtb__1405))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1406, dtb__1407, dtb__1408, dtb__1409) -> ((((v_floatCtor dtb__1406) dtb__1407) dtb__1408) (v_floatArgsLift dtb__1409))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1410, dtb__1411, dtb__1412, dtb__1413, dtb__1414) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((v_floatIr dtb__1410), dtb__1411, (v_floatAltM dtb__1412), (v_floatAltM dtb__1413), (v_floatAltM dtb__1414)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1415, dtb__1416, dtb__1417, dtb__1418) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1415, dtb__1416, (v_floatIr dtb__1417), ((B_dData_dList.v_map v_floatAlt) dtb__1418)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1419, dtb__1420, dtb__1421) -> (Vuna_dIr_dModel.C_Ir_IrIf ((v_floatIr dtb__1419), (v_floatIr dtb__1420), (v_floatIr dtb__1421)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1422, dtb__1423, dtb__1424) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1422, (v_floatIr dtb__1423), (v_floatIr dtb__1424)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1425, dtb__1426) -> ((v_floatRtApp dtb__1425) ((B_dData_dList.v_map v_floatIr) dtb__1426))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1427, dtb__1428, dtb__1429) -> (((v_floatApp dtb__1427) (v_floatIr dtb__1428)) (v_floatIr dtb__1429))
  | _ -> mc0
))
# 1714 "app/Vuna/Target/Native/Inline.vuna"
and v_floatApp = (fun (mc0 : (Vuna_dIr_dModel.t_IrTy, Vuna_dIr_dModel.t_IrTy) B_dData_dTuple.t_Tuple2 B_dData_dMaybe.t_Maybe) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1430, dtb__1431, dtb__1432) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1430, dtb__1431, (v_floatIr (Vuna_dIr_dModel.C_Ir_IrApp (mc0, dtb__1432, mc2)))))
  | _ -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1433, dtb__1434, dtb__1435) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1433, dtb__1434, (v_floatIr (Vuna_dIr_dModel.C_Ir_IrApp (mc0, mc1, dtb__1435)))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrApp (mc0, mc1, mc2))
)
))
# 1719 "app/Vuna/Target/Native/Inline.vuna"
and v_floatAlt = (fun (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (v_floatIr (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 1722 "app/Vuna/Target/Native/Inline.vuna"
and v_floatAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1436) -> (B_dData_dMaybe.C_Maybe_Just ((v_floatAlt dtb__1436)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1692 "app/Vuna/Target/Native/Inline.vuna"
let v_floatDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1437, dtb__1438, dtb__1439, dtb__1440, dtb__1441, dtb__1442, dtb__1443, dtb__1444) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1437, dtb__1438, dtb__1439, dtb__1440, (v_floatIr dtb__1441), dtb__1442, dtb__1443, dtb__1444))
  | _ -> failwith "DT: impossible branch"
))

# 1689 "app/Vuna/Target/Native/Inline.vuna"
let v_floatDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map v_floatDef) defs))

# 1796 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_binderIds = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1445, dtb__1446) -> (Core.C_List__x58__x58_ ((dtb__1445).Vuna_dIr_dModel.f_IrBinder_irBinderId, (v_binderIds dtb__1446)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1901 "app/Vuna/Target/Native/Inline.vuna"
let rec v_allVarsIn = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1447, dtb__1448, dtb__1449) -> ((v_allVarsIn mc0) dtb__1449)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1450, dtb__1451) -> ((v_allVarsInList mc0) dtb__1451)
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__1452) -> true
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__1453) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1454) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1455) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1456) -> ((v_memInt (dtb__1456).Vuna_dIr_dModel.f_IrBinder_irBinderId) mc0)
  | _ -> false
))
# 1911 "app/Vuna/Target/Native/Inline.vuna"
and v_allVarsInList = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1457, dtb__1458) -> (if ((v_allVarsIn mc0) dtb__1457) then ((v_allVarsInList mc0) dtb__1458) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1928 "app/Vuna/Target/Native/Inline.vuna"
let v_isLit = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1459) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1460) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1461) -> true
  | _ -> false
))

# 1915 "app/Vuna/Target/Native/Inline.vuna"
let rec v_totalScalar = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1462, dtb__1463, dtb__1464) -> (v_totalScalar dtb__1464)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1465, dtb__1466) -> (if (v_isDivLike (Vuna_dIr_dSym.v_irRtSymText dtb__1465)) then (if (v_divisorSafe dtb__1466) then (v_allTotal dtb__1466) else false) else (if ((v_memStr (Vuna_dIr_dSym.v_irRtSymText dtb__1465)) v_scalarArgSyms) then (v_allTotal dtb__1466) else false))
  | _ -> false
))
# 1924 "app/Vuna/Target/Native/Inline.vuna"
and v_allTotal = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1467, dtb__1468) -> (if (if (v_totalScalar dtb__1467) then true else (v_isLit dtb__1467)) then (v_allTotal dtb__1468) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 1934 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_altBodiesOf = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1469, dtb__1470) -> (Core.C_List__x58__x58_ ((dtb__1469).Vuna_dIr_dModel.f_IrAlt_irAltBody, (v_altBodiesOf dtb__1470)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1938 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_fieldExprs = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1471, dtb__1472) -> (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_secondOf dtb__1471), (v_fieldExprs dtb__1472)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1948 "app/Vuna/Target/Native/Inline.vuna"
let rec v_exprKey = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1473, dtb__1474) -> (match (v_allKeys dtb__1474) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1475) -> (B_dData_dMaybe.C_Maybe_Just ((String.concat "" ["o"; (Vuna_dIr_dSym.v_irRtSymText dtb__1473); "("; ((B_dData_dString.v_join ",") dtb__1475); ")"])))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__1476) -> (B_dData_dMaybe.C_Maybe_Just ((if dtb__1476 then "b1" else "b0")))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__1477) -> (B_dData_dMaybe.C_Maybe_Just (("i" ^ (string_of_int dtb__1477))))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__1478) -> (B_dData_dMaybe.C_Maybe_Just (("v" ^ (string_of_int (dtb__1478).Vuna_dIr_dModel.f_IrBinder_irBinderId))))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1958 "app/Vuna/Target/Native/Inline.vuna"
and v_allKeys = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1479, dtb__1480) -> (match (v_exprKey dtb__1479) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1481) -> (match (v_allKeys dtb__1480) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1482) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ (dtb__1481, dtb__1482))))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 1897 "app/Vuna/Target/Native/Inline.vuna"
let v_cseKey = (fun (params : int Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (if (if ((Vuna_dIr_dModel.v_irSize ir) >= 5) then ((v_allVarsIn params) ir) else false) then (v_totalScalar ir) else false) then (v_exprKey ir) else B_dData_dMaybe.C_Maybe_Nothing))

# 1942 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_replaceFieldsCse = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrBinder) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1483, dtb__1484) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__1483); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_replaceCse mc0) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__1483)) }, (((v_replaceFieldsCse mc0) mc1) dtb__1484)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 1999 "app/Vuna/Target/Native/Inline.vuna"
and v_replaceCse = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrBinder) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1485, dtb__1486, dtb__1487, dtb__1488, dtb__1489) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1485, dtb__1486, dtb__1487, dtb__1488, (((v_replaceCse mc0) mc1) dtb__1489)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1490) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map ((v_replaceCse mc0) mc1)) dtb__1490)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1491) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_replaceCse mc0) mc1) dtb__1491)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1492, dtb__1493, dtb__1494) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__1492, dtb__1493, (((v_replaceCse mc0) mc1) dtb__1494)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1495, dtb__1496, dtb__1497, dtb__1498) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_replaceCse mc0) mc1) dtb__1495), dtb__1496, (((v_replaceFieldsCse mc0) mc1) dtb__1497), dtb__1498))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1499, dtb__1500, dtb__1501, dtb__1502) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_replaceCse mc0) mc1) dtb__1499), dtb__1500, dtb__1501, dtb__1502))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1503, dtb__1504, dtb__1505, dtb__1506) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1503, dtb__1504, dtb__1505, ((B_dData_dList.v_map ((v_replaceCse mc0) mc1)) dtb__1506)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1507, dtb__1508, dtb__1509, dtb__1510, dtb__1511) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_replaceCse mc0) mc1) dtb__1507), dtb__1508, (((v_replaceAltMCse mc0) mc1) dtb__1509), (((v_replaceAltMCse mc0) mc1) dtb__1510), (((v_replaceAltMCse mc0) mc1) dtb__1511)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1512, dtb__1513, dtb__1514, dtb__1515) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__1512, dtb__1513, (((v_replaceCse mc0) mc1) dtb__1514), ((B_dData_dList.v_map ((v_replaceAltCse mc0) mc1)) dtb__1515)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1516, dtb__1517, dtb__1518) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_replaceCse mc0) mc1) dtb__1516), (((v_replaceCse mc0) mc1) dtb__1517), (((v_replaceCse mc0) mc1) dtb__1518)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1519, dtb__1520, dtb__1521) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__1519, (((v_replaceCse mc0) mc1) dtb__1520), (((v_replaceCse mc0) mc1) dtb__1521)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1522, dtb__1523, dtb__1524) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__1522, (((v_replaceCse mc0) mc1) dtb__1523), (((v_replaceCse mc0) mc1) dtb__1524)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1525, dtb__1526, dtb__1527) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1525, dtb__1526, (((v_replaceCse mc0) mc1) dtb__1527)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1528, dtb__1529) -> (if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_exprKey mc2)) (B_dData_dMaybe.C_Maybe_Just (mc0))) then (Vuna_dIr_dModel.C_Ir_IrVar (mc1)) else (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1528, ((B_dData_dList.v_map ((v_replaceCse mc0) mc1)) dtb__1529))))
  | _ -> mc2
))
# 2026 "app/Vuna/Target/Native/Inline.vuna"
and v_replaceAltCse = (fun (key : string) (b : Vuna_dIr_dModel.t_IrBinder) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_replaceCse key) b) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 2029 "app/Vuna/Target/Native/Inline.vuna"
and v_replaceAltMCse = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrBinder) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1530) -> (B_dData_dMaybe.C_Maybe_Just ((((v_replaceAltCse mc0) mc1) dtb__1530)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1994 "app/Vuna/Target/Native/Inline.vuna"
let[@tail_mod_cons] rec v_altBodies = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1531, dtb__1532) -> (match dtb__1531 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1533) -> (Core.C_List__x58__x58_ ((dtb__1533).Vuna_dIr_dModel.f_IrAlt_irAltBody, (v_altBodies dtb__1532)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_altBodies dtb__1532)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 1977 "app/Vuna/Target/Native/Inline.vuna"
let v_childrenOf = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1534, dtb__1535, dtb__1536, dtb__1537, dtb__1538) -> (Core.C_List__x58__x58_ (dtb__1538, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1539) -> dtb__1539
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1540) -> (Core.C_List__x58__x58_ (dtb__1540, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1541, dtb__1542, dtb__1543) -> (Core.C_List__x58__x58_ (dtb__1543, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1544, dtb__1545) -> dtb__1545
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1546, dtb__1547, dtb__1548, dtb__1549) -> (Core.C_List__x58__x58_ (dtb__1546, (v_fieldExprs dtb__1548)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1550, dtb__1551, dtb__1552, dtb__1553) -> (Core.C_List__x58__x58_ (dtb__1550, Core.C_List_Nil))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1554, dtb__1555, dtb__1556, dtb__1557) -> dtb__1557
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1558, dtb__1559, dtb__1560, dtb__1561, dtb__1562) -> (Core.C_List__x58__x58_ (dtb__1558, (v_altBodies (Core.C_List__x58__x58_ (dtb__1560, (Core.C_List__x58__x58_ (dtb__1561, (Core.C_List__x58__x58_ (dtb__1562, Core.C_List_Nil)))))))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1563, dtb__1564, dtb__1565, dtb__1566) -> (Core.C_List__x58__x58_ (dtb__1565, (v_altBodiesOf dtb__1566)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1567, dtb__1568, dtb__1569) -> (Core.C_List__x58__x58_ (dtb__1567, (Core.C_List__x58__x58_ (dtb__1568, (Core.C_List__x58__x58_ (dtb__1569, Core.C_List_Nil))))))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1570, dtb__1571, dtb__1572) -> (Core.C_List__x58__x58_ (dtb__1571, (Core.C_List__x58__x58_ (dtb__1572, Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1573, dtb__1574, dtb__1575) -> (Core.C_List__x58__x58_ (dtb__1574, (Core.C_List__x58__x58_ (dtb__1575, Core.C_List_Nil))))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1576, dtb__1577, dtb__1578) -> (Core.C_List__x58__x58_ (dtb__1578, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 1968 "app/Vuna/Target/Native/Inline.vuna"
let rec v_countCse = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1579, dtb__1580) -> ((if (((Core.v__x61__x61_ (B_dData_dMaybe.v_Eq_ue3b81211eb806eeb_uBase_x36_46_x36_Data_x36_46_x36_Maybe_x36_46_x36_Maybe_ua B_dData_dString.v_Eq_ue3b81211eb806eeb_uCore_x36_46_x36_String)) (v_exprKey mc1)) (B_dData_dMaybe.C_Maybe_Just (mc0))) then 1 else 0) + ((v_sumCount mc0) (v_childrenOf mc1)))
  | _ -> ((v_sumCount mc0) (v_childrenOf mc1))
))
# 1973 "app/Vuna/Target/Native/Inline.vuna"
and v_sumCount = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__1581, dtb__1582) -> (((v_countCse mc0) dtb__1581) + ((v_sumCount mc0) dtb__1582))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 1821 "app/Vuna/Target/Native/Inline.vuna"
let rec v_findCse = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__1583, dtb__1584, dtb__1585, dtb__1586, dtb__1587) -> (((v_findCse mc0) mc1) dtb__1587)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__1588) -> (((v_findCseList mc0) mc1) dtb__1588)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__1589) -> (((v_findCse mc0) mc1) dtb__1589)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__1590, dtb__1591, dtb__1592) -> (((v_findCse mc0) mc1) dtb__1592)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__1593, dtb__1594, dtb__1595, dtb__1596) -> (match (((v_findCse mc0) mc1) dtb__1593) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1597) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1597))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseFields mc0) mc1) dtb__1595)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__1598, dtb__1599, dtb__1600, dtb__1601) -> (((v_findCse mc0) mc1) dtb__1598)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__1602, dtb__1603, dtb__1604, dtb__1605) -> (((v_findCseList mc0) mc1) dtb__1605)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__1606, dtb__1607, dtb__1608, dtb__1609, dtb__1610) -> (match (((v_findCse mc0) mc1) dtb__1606) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1611) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1611))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_findCseAltM mc0) mc1) dtb__1608) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1612) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1612))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_findCseAltM mc0) mc1) dtb__1609) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1613) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1613))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseAltM mc0) mc1) dtb__1610)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__1614, dtb__1615, dtb__1616, dtb__1617) -> ((((v_findCseAlts mc0) mc1) dtb__1616) dtb__1617)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__1618, dtb__1619, dtb__1620) -> (match (((v_findCse mc0) mc1) dtb__1618) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1621) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1621))
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (((v_findCse mc0) mc1) dtb__1619) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1622) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1622))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCse mc0) mc1) dtb__1620)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__1623, dtb__1624, dtb__1625) -> (match (((v_findCse mc0) mc1) dtb__1624) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1626) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1626))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCse mc0) mc1) dtb__1625)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__1627, dtb__1628, dtb__1629) -> (match (((v_findCse mc0) mc1) dtb__1628) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1630) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1630))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCse mc0) mc1) dtb__1629)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1631, dtb__1632, dtb__1633) -> (((v_findCse mc0) mc1) dtb__1633)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__1634, dtb__1635) -> (match ((v_cseKey mc0) mc2) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1636) -> (if (((v_countCse dtb__1636) mc1) >= 2) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1636; B_dData_dTuple.f_Tuple2_t2_u1 = mc2 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
# 1865 "app/Vuna/Target/Native/Inline.vuna"
and v_findCseList = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1637, dtb__1638) -> (match (((v_findCse mc0) mc1) dtb__1637) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1639) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1639))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseList mc0) mc1) dtb__1638)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1872 "app/Vuna/Target/Native/Inline.vuna"
and v_findCseFields = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1640, dtb__1641) -> (match (((v_findCse mc0) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__1640)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1642) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1642))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseFields mc0) mc1) dtb__1641)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1879 "app/Vuna/Target/Native/Inline.vuna"
and v_findCseAlts = (fun (params : int Core.t_List) (whole : Vuna_dIr_dModel.t_Ir) (scrut : Vuna_dIr_dModel.t_Ir) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match (((v_findCse params) whole) scrut) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1643) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1643))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseAltsGo params) whole) alts)
  | _ -> failwith "DT: impossible branch"
))
# 1885 "app/Vuna/Target/Native/Inline.vuna"
and v_findCseAltsGo = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__1644, dtb__1645) -> (match (((v_findCse mc0) mc1) (dtb__1644).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1646) -> (B_dData_dMaybe.C_Maybe_Just (dtb__1646))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCseAltsGo mc0) mc1) dtb__1645)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))
# 1892 "app/Vuna/Target/Native/Inline.vuna"
and v_findCseAltM = (fun (mc0 : int Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__1647) -> (((v_findCse mc0) mc1) (dtb__1647).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 1803 "app/Vuna/Target/Native/Inline.vuna"
let v_cseDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1648, dtb__1649, dtb__1650, dtb__1651, dtb__1652, dtb__1653, dtb__1654, dtb__1655) -> (let body1 = (match dtb__1652 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__1656, dtb__1657, dtb__1658) -> (if ((Vuna_dIr_dModel.v_irSize dtb__1658) > 512) then dtb__1652 else (let nd_uscrut12 = (((v_findCse (v_binderIds dtb__1656)) dtb__1658) dtb__1658) in (match nd_uscrut12 with
  | B_dData_dMaybe.C_Maybe_Nothing -> dtb__1652
  | B_dData_dMaybe.C_Maybe_Just (dtb__1659) -> (match dtb__1659 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__1660; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__1661 } -> (let b = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (Vuna_dIr_dSynthetic.v_backendBinderId 500); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("__cse")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing } in (Vuna_dIr_dModel.C_Ir_IrLam (dtb__1656, dtb__1657, (Vuna_dIr_dModel.C_Ir_IrLet ((Core.C_List__x58__x58_ (b, Core.C_List_Nil)), dtb__1661, (((v_replaceCse dtb__1660) b) dtb__1658))))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> dtb__1652
) in (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__1648, dtb__1649, dtb__1650, dtb__1651, body1, dtb__1653, dtb__1654, dtb__1655)))
  | _ -> failwith "DT: impossible branch"
))

# 1800 "app/Vuna/Target/Native/Inline.vuna"
let v_cseDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((B_dData_dList.v_map v_cseDef) defs))

# 50 "app/Vuna/Target/Native/Inline.vuna"
let v_inlUsed = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1662; f_Inl_inlCount = dtb__1663; f_Inl_inlRec = dtb__1664; f_Inl_inlNext = dtb__1665; f_Inl_inlOut = dtb__1666; f_Inl_inlDefs = dtb__1667; f_Inl_inlArity = dtb__1668; f_Inl_inlOk = dtb__1669; f_Inl_inlNodes = dtb__1670; f_Inl_inlHits = dtb__1671; f_Inl_inlFuel = dtb__1672 } -> dtb__1662
  | _ -> failwith "DT: impossible branch"
))

# 51 "app/Vuna/Target/Native/Inline.vuna"
let v_inlCount = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1673; f_Inl_inlCount = dtb__1674; f_Inl_inlRec = dtb__1675; f_Inl_inlNext = dtb__1676; f_Inl_inlOut = dtb__1677; f_Inl_inlDefs = dtb__1678; f_Inl_inlArity = dtb__1679; f_Inl_inlOk = dtb__1680; f_Inl_inlNodes = dtb__1681; f_Inl_inlHits = dtb__1682; f_Inl_inlFuel = dtb__1683 } -> dtb__1674
  | _ -> failwith "DT: impossible branch"
))

# 52 "app/Vuna/Target/Native/Inline.vuna"
let v_inlRec = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1684; f_Inl_inlCount = dtb__1685; f_Inl_inlRec = dtb__1686; f_Inl_inlNext = dtb__1687; f_Inl_inlOut = dtb__1688; f_Inl_inlDefs = dtb__1689; f_Inl_inlArity = dtb__1690; f_Inl_inlOk = dtb__1691; f_Inl_inlNodes = dtb__1692; f_Inl_inlHits = dtb__1693; f_Inl_inlFuel = dtb__1694 } -> dtb__1686
  | _ -> failwith "DT: impossible branch"
))

# 55 "app/Vuna/Target/Native/Inline.vuna"
let v_inlNext = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1695; f_Inl_inlCount = dtb__1696; f_Inl_inlRec = dtb__1697; f_Inl_inlNext = dtb__1698; f_Inl_inlOut = dtb__1699; f_Inl_inlDefs = dtb__1700; f_Inl_inlArity = dtb__1701; f_Inl_inlOk = dtb__1702; f_Inl_inlNodes = dtb__1703; f_Inl_inlHits = dtb__1704; f_Inl_inlFuel = dtb__1705 } -> dtb__1698
  | _ -> failwith "DT: impossible branch"
))

# 56 "app/Vuna/Target/Native/Inline.vuna"
let v_inlOut = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1706; f_Inl_inlCount = dtb__1707; f_Inl_inlRec = dtb__1708; f_Inl_inlNext = dtb__1709; f_Inl_inlOut = dtb__1710; f_Inl_inlDefs = dtb__1711; f_Inl_inlArity = dtb__1712; f_Inl_inlOk = dtb__1713; f_Inl_inlNodes = dtb__1714; f_Inl_inlHits = dtb__1715; f_Inl_inlFuel = dtb__1716 } -> dtb__1710
  | _ -> failwith "DT: impossible branch"
))

# 58 "app/Vuna/Target/Native/Inline.vuna"
let v_inlDefs = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1717; f_Inl_inlCount = dtb__1718; f_Inl_inlRec = dtb__1719; f_Inl_inlNext = dtb__1720; f_Inl_inlOut = dtb__1721; f_Inl_inlDefs = dtb__1722; f_Inl_inlArity = dtb__1723; f_Inl_inlOk = dtb__1724; f_Inl_inlNodes = dtb__1725; f_Inl_inlHits = dtb__1726; f_Inl_inlFuel = dtb__1727 } -> dtb__1722
  | _ -> failwith "DT: impossible branch"
))

# 59 "app/Vuna/Target/Native/Inline.vuna"
let v_inlArity = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1728; f_Inl_inlCount = dtb__1729; f_Inl_inlRec = dtb__1730; f_Inl_inlNext = dtb__1731; f_Inl_inlOut = dtb__1732; f_Inl_inlDefs = dtb__1733; f_Inl_inlArity = dtb__1734; f_Inl_inlOk = dtb__1735; f_Inl_inlNodes = dtb__1736; f_Inl_inlHits = dtb__1737; f_Inl_inlFuel = dtb__1738 } -> dtb__1734
  | _ -> failwith "DT: impossible branch"
))

# 60 "app/Vuna/Target/Native/Inline.vuna"
let v_inlOk = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1739; f_Inl_inlCount = dtb__1740; f_Inl_inlRec = dtb__1741; f_Inl_inlNext = dtb__1742; f_Inl_inlOut = dtb__1743; f_Inl_inlDefs = dtb__1744; f_Inl_inlArity = dtb__1745; f_Inl_inlOk = dtb__1746; f_Inl_inlNodes = dtb__1747; f_Inl_inlHits = dtb__1748; f_Inl_inlFuel = dtb__1749 } -> dtb__1746
  | _ -> failwith "DT: impossible branch"
))

# 62 "app/Vuna/Target/Native/Inline.vuna"
let v_inlNodes = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1750; f_Inl_inlCount = dtb__1751; f_Inl_inlRec = dtb__1752; f_Inl_inlNext = dtb__1753; f_Inl_inlOut = dtb__1754; f_Inl_inlDefs = dtb__1755; f_Inl_inlArity = dtb__1756; f_Inl_inlOk = dtb__1757; f_Inl_inlNodes = dtb__1758; f_Inl_inlHits = dtb__1759; f_Inl_inlFuel = dtb__1760 } -> dtb__1758
  | _ -> failwith "DT: impossible branch"
))

# 63 "app/Vuna/Target/Native/Inline.vuna"
let v_inlHits = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1761; f_Inl_inlCount = dtb__1762; f_Inl_inlRec = dtb__1763; f_Inl_inlNext = dtb__1764; f_Inl_inlOut = dtb__1765; f_Inl_inlDefs = dtb__1766; f_Inl_inlArity = dtb__1767; f_Inl_inlOk = dtb__1768; f_Inl_inlNodes = dtb__1769; f_Inl_inlHits = dtb__1770; f_Inl_inlFuel = dtb__1771 } -> dtb__1770
  | _ -> failwith "DT: impossible branch"
))

# 67 "app/Vuna/Target/Native/Inline.vuna"
let v_inlFuel = (fun (p : t_Inl) -> (match p with
  | { f_Inl_inlUsed = dtb__1772; f_Inl_inlCount = dtb__1773; f_Inl_inlRec = dtb__1774; f_Inl_inlNext = dtb__1775; f_Inl_inlOut = dtb__1776; f_Inl_inlDefs = dtb__1777; f_Inl_inlArity = dtb__1778; f_Inl_inlOk = dtb__1779; f_Inl_inlNodes = dtb__1780; f_Inl_inlHits = dtb__1781; f_Inl_inlFuel = dtb__1782 } -> dtb__1782
  | _ -> failwith "DT: impossible branch"
))

# 710 "app/Vuna/Target/Native/Inline.vuna"
let v_tiUsed = (fun (p : t_TInl) -> (match p with
  | { f_TInl_tiUsed = dtb__1783; f_TInl_tiChanged = dtb__1784; f_TInl_tiOut = dtb__1785 } -> dtb__1783
  | _ -> failwith "DT: impossible branch"
))

# 711 "app/Vuna/Target/Native/Inline.vuna"
let v_tiChanged = (fun (p : t_TInl) -> (match p with
  | { f_TInl_tiUsed = dtb__1786; f_TInl_tiChanged = dtb__1787; f_TInl_tiOut = dtb__1788 } -> dtb__1787
  | _ -> failwith "DT: impossible branch"
))

# 712 "app/Vuna/Target/Native/Inline.vuna"
let v_tiOut = (fun (p : t_TInl) -> (match p with
  | { f_TInl_tiUsed = dtb__1789; f_TInl_tiChanged = dtb__1790; f_TInl_tiOut = dtb__1791 } -> dtb__1791
  | _ -> failwith "DT: impossible branch"
))

# 863 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrName = (fun (p : t_LsrPlan) -> (match p with
  | { f_LsrPlan_lsrName = dtb__1792; f_LsrPlan_lsrArity = dtb__1793; f_LsrPlan_lsrIdx = dtb__1794; f_LsrPlan_lsrId = dtb__1795; f_LsrPlan_lsrK = dtb__1796 } -> dtb__1792
  | _ -> failwith "DT: impossible branch"
))

# 864 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrArity = (fun (p : t_LsrPlan) -> (match p with
  | { f_LsrPlan_lsrName = dtb__1797; f_LsrPlan_lsrArity = dtb__1798; f_LsrPlan_lsrIdx = dtb__1799; f_LsrPlan_lsrId = dtb__1800; f_LsrPlan_lsrK = dtb__1801 } -> dtb__1798
  | _ -> failwith "DT: impossible branch"
))

# 865 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrIdx = (fun (p : t_LsrPlan) -> (match p with
  | { f_LsrPlan_lsrName = dtb__1802; f_LsrPlan_lsrArity = dtb__1803; f_LsrPlan_lsrIdx = dtb__1804; f_LsrPlan_lsrId = dtb__1805; f_LsrPlan_lsrK = dtb__1806 } -> dtb__1804
  | _ -> failwith "DT: impossible branch"
))

# 866 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrId = (fun (p : t_LsrPlan) -> (match p with
  | { f_LsrPlan_lsrName = dtb__1807; f_LsrPlan_lsrArity = dtb__1808; f_LsrPlan_lsrIdx = dtb__1809; f_LsrPlan_lsrId = dtb__1810; f_LsrPlan_lsrK = dtb__1811 } -> dtb__1810
  | _ -> failwith "DT: impossible branch"
))

# 867 "app/Vuna/Target/Native/Inline.vuna"
let v_lsrK = (fun (p : t_LsrPlan) -> (match p with
  | { f_LsrPlan_lsrName = dtb__1812; f_LsrPlan_lsrArity = dtb__1813; f_LsrPlan_lsrIdx = dtb__1814; f_LsrPlan_lsrId = dtb__1815; f_LsrPlan_lsrK = dtb__1816 } -> dtb__1816
  | _ -> failwith "DT: impossible branch"
))

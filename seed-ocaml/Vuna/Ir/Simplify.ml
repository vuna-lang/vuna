open Vuna_runtime
# 44 "Vuna/Ir/Simplify.vuna"
let v_fuelOf = (fun (body : Vuna_dIr_dModel.t_Ir) -> (64 + (8 * (Vuna_dIr_dModel.v_irSize body))))

# 176 "Vuna/Ir/Simplify.vuna"
let v_stripTopTail = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__0) -> dtb__0
  | _ -> mc0
))

# 183 "Vuna/Ir/Simplify.vuna"
let v_isEmpty = (fun mc0 -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__1, dtb__2) -> false
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 201 "Vuna/Ir/Simplify.vuna"
let rec v_findCtorAlt = (fun (mc0 : string) (mc1 : string) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__3, dtb__4) -> (match (dtb__3).Vuna_dIr_dModel.f_IrAlt_irAltCtor with
  | B_dData_dMaybe.C_Maybe_Just (dtb__5) -> (if (if ((B_dData_dTuple_dOps.v_firstOf dtb__5) = mc0) then ((B_dData_dTuple_dOps.v_secondOf dtb__5) = mc1) else false) then (B_dData_dMaybe.C_Maybe_Just (dtb__3)) else (((v_findCtorAlt mc0) mc1) dtb__4))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_findCtorAlt mc0) mc1) dtb__4)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 208 "Vuna/Ir/Simplify.vuna"
let rec v_findCatchAll = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__6, dtb__7) -> (match (dtb__6).Vuna_dIr_dModel.f_IrAlt_irAltCtor with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just (dtb__6))
  | B_dData_dMaybe.C_Maybe_Just (dtb__8) -> (v_findCatchAll dtb__7)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 216 "Vuna/Ir/Simplify.vuna"
let rec v_zipKept = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (if (dtb__9).Vuna_dIr_dModel.f_IrBinder_irBinderErased then ((v_zipKept dtb__10) mc1) else (match mc1 with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match ((v_zipKept dtb__10) dtb__12) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__13) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__11 }, dtb__13))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__14, dtb__15) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 253 "Vuna/Ir/Simplify.vuna"
let rec v_pickArg = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> (if (mc1 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__16)) else ((v_pickArg dtb__17) (mc1 - 1)))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 272 "Vuna/Ir/Simplify.vuna"
let[@tail_mod_cons] rec v_keptBinders = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (if (dtb__18).Vuna_dIr_dModel.f_IrBinder_irBinderErased then (v_keptBinders dtb__19) else (Core.C_List__x58__x58_ (dtb__18, (v_keptBinders dtb__19))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 339 "Vuna/Ir/Simplify.vuna"
let rec v_anyBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__20) then true else ((v_anyBinder mc0) dtb__21))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 283 "Vuna/Ir/Simplify.vuna"
let rec v_subst = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__22, dtb__23, dtb__24, dtb__25, dtb__26) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__22, dtb__23, dtb__24, dtb__25, (((v_subst mc0) mc1) dtb__26)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__27) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_substList mc0) mc1) dtb__27)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__28, dtb__29, dtb__30, dtb__31, dtb__32) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_subst mc0) mc1) dtb__28), dtb__29, (((v_substAltM mc0) mc1) dtb__30), (((v_substAltM mc0) mc1) dtb__31), (((v_substAltM mc0) mc1) dtb__32)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__33, dtb__34, dtb__35, dtb__36) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__33, dtb__34, (((v_subst mc0) mc1) dtb__35), (((v_substAlts mc0) mc1) dtb__36)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__37, dtb__38, dtb__39) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_subst mc0) mc1) dtb__37), (((v_subst mc0) mc1) dtb__38), (((v_subst mc0) mc1) dtb__39)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__40) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_subst mc0) mc1) dtb__40)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__41, dtb__42, dtb__43) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__41, (((v_subst mc0) mc1) dtb__42), (((v_subst mc0) mc1) dtb__43)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__44, dtb__45, dtb__46) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__44, dtb__45, (if ((v_anyBinder mc0) dtb__44) then dtb__46 else (((v_subst mc0) mc1) dtb__46))))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__47, dtb__48, dtb__49) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__47, (((v_subst mc0) mc1) dtb__48), (if ((v_anyBinder mc0) dtb__47) then dtb__49 else (((v_subst mc0) mc1) dtb__49))))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__50, dtb__51, dtb__52) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__50, dtb__51, (((v_subst mc0) mc1) dtb__52)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__53, dtb__54) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__53, (((v_substList mc0) mc1) dtb__54)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__55, dtb__56, dtb__57, dtb__58) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_subst mc0) mc1) dtb__55), dtb__56, (((v_substFields mc0) mc1) dtb__57), dtb__58))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__59, dtb__60, dtb__61, dtb__62) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_subst mc0) mc1) dtb__59), dtb__60, dtb__61, dtb__62))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__63, dtb__64, dtb__65, dtb__66) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__63, dtb__64, dtb__65, (((v_substList mc0) mc1) dtb__66)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__67) -> (Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__67))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__68) -> (Vuna_dIr_dModel.C_Ir_IrBool (dtb__68))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__69) -> (Vuna_dIr_dModel.C_Ir_IrStr (dtb__69))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__70) -> (Vuna_dIr_dModel.C_Ir_IrInt (dtb__70))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__71) -> (Vuna_dIr_dModel.C_Ir_IrRt (dtb__71))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__72) -> (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__72))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__73) -> (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__73) then mc1 else (Vuna_dIr_dModel.C_Ir_IrVar (dtb__73)))
  | _ -> failwith "DT: impossible branch"
))
# 316 "Vuna/Ir/Simplify.vuna"
and v_substList = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__74, dtb__75) -> (Core.C_List__x58__x58_ ((((v_subst mc0) mc1) dtb__74), (((v_substList mc0) mc1) dtb__75)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 320 "Vuna/Ir/Simplify.vuna"
and v_substFields = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__76, dtb__77) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__76); B_dData_dTuple.f_Tuple2_t2_u1 = (((v_subst mc0) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__76)) }, (((v_substFields mc0) mc1) dtb__77)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 324 "Vuna/Ir/Simplify.vuna"
and v_substAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__78, dtb__79) -> (Core.C_List__x58__x58_ ((((v_substAlt mc0) mc1) dtb__78), (((v_substAlts mc0) mc1) dtb__79)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 328 "Vuna/Ir/Simplify.vuna"
and v_substAlt = (fun (b : Vuna_dIr_dModel.t_IrBinder) (repl : Vuna_dIr_dModel.t_Ir) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (if ((v_anyBinder b) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders) then (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody else (((v_subst b) repl) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody)) })
# 335 "Vuna/Ir/Simplify.vuna"
and v_substAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc2 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__80) -> (B_dData_dMaybe.C_Maybe_Just ((((v_substAlt mc0) mc1) dtb__80)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 279 "Vuna/Ir/Simplify.vuna"
let rec v_substPairs = (fun (mc0 : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (match dtb__81 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__83; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__84 } -> ((v_substPairs dtb__82) (((v_subst dtb__83) dtb__84) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc1
  | _ -> failwith "DT: impossible branch"
))

# 343 "Vuna/Ir/Simplify.vuna"
let rec v_usesBinder = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__85, dtb__86, dtb__87, dtb__88, dtb__89) -> ((v_usesBinder mc0) dtb__89)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__90) -> ((v_usesBinderList mc0) dtb__90)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__91, dtb__92, dtb__93, dtb__94, dtb__95) -> (((((v_usesBinder mc0) dtb__91) + ((v_usesBinderAltM mc0) dtb__93)) + ((v_usesBinderAltM mc0) dtb__94)) + ((v_usesBinderAltM mc0) dtb__95))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__96, dtb__97, dtb__98, dtb__99) -> (((v_usesBinder mc0) dtb__98) + ((v_usesBinderAlts mc0) dtb__99))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__100, dtb__101, dtb__102) -> ((((v_usesBinder mc0) dtb__100) + ((v_usesBinder mc0) dtb__101)) + ((v_usesBinder mc0) dtb__102))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__103) -> ((v_usesBinder mc0) dtb__103)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__104, dtb__105, dtb__106) -> (((v_usesBinder mc0) dtb__105) + ((v_usesBinder mc0) dtb__106))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__107, dtb__108, dtb__109) -> (if ((v_anyBinder mc0) dtb__107) then 0 else ((v_usesBinder mc0) dtb__109))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__110, dtb__111, dtb__112) -> (((v_usesBinder mc0) dtb__111) + (if ((v_anyBinder mc0) dtb__110) then 0 else ((v_usesBinder mc0) dtb__112)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__113, dtb__114, dtb__115) -> ((v_usesBinder mc0) dtb__115)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__116, dtb__117) -> ((v_usesBinderList mc0) dtb__117)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__118, dtb__119, dtb__120, dtb__121) -> (((v_usesBinder mc0) dtb__118) + ((v_usesBinderFields mc0) dtb__120))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__122, dtb__123, dtb__124, dtb__125) -> ((v_usesBinder mc0) dtb__122)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__126, dtb__127, dtb__128, dtb__129) -> ((v_usesBinderList mc0) dtb__129)
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__130) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__131) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__132) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__133) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__134) -> 0
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__135) -> 0
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__136) -> (if ((Vuna_dIr_dModel.v_sameBinderId mc0) dtb__136) then 1 else 0)
  | _ -> failwith "DT: impossible branch"
))
# 368 "Vuna/Ir/Simplify.vuna"
and v_usesBinderList = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__137, dtb__138) -> (((v_usesBinder mc0) dtb__137) + ((v_usesBinderList mc0) dtb__138))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 372 "Vuna/Ir/Simplify.vuna"
and v_usesBinderFields = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__139, dtb__140) -> (((v_usesBinder mc0) (B_dData_dTuple_dOps.v_secondOf dtb__139)) + ((v_usesBinderFields mc0) dtb__140))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 376 "Vuna/Ir/Simplify.vuna"
and v_usesBinderAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__141, dtb__142) -> (((v_usesBinderAlt mc0) dtb__141) + ((v_usesBinderAlts mc0) dtb__142))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))
# 380 "Vuna/Ir/Simplify.vuna"
and v_usesBinderAlt = (fun (b : Vuna_dIr_dModel.t_IrBinder) (alt : Vuna_dIr_dModel.t_IrAlt) -> (if ((v_anyBinder b) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders) then 0 else ((v_usesBinder b) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody)))
# 383 "Vuna/Ir/Simplify.vuna"
and v_usesBinderAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__143) -> ((v_usesBinderAlt mc0) dtb__143)
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | _ -> failwith "DT: impossible branch"
))

# 392 "Vuna/Ir/Simplify.vuna"
let v_isTrivial = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__144) -> true
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__145) -> true
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__146) -> true
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__147) -> true
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__148) -> true
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__149) -> true
  | _ -> false
))

# 235 "Vuna/Ir/Simplify.vuna"
let rec v_allTotal = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__150, dtb__151) -> (if (v_isTotal dtb__150) then (v_allTotal dtb__151) else false)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))
# 403 "Vuna/Ir/Simplify.vuna"
and v_isTotal = (fun (ir : Vuna_dIr_dModel.t_Ir) -> (if (v_isTrivial ir) then true else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__152, dtb__153, dtb__154, dtb__155) -> (v_allTotal dtb__155)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__156, dtb__157, dtb__158, dtb__159) -> (v_isTotal dtb__156)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__160, dtb__161, dtb__162) -> (v_isTotal dtb__162)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__163) -> (v_isTotal dtb__163)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__164) -> false
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__165) -> false
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__166, dtb__167, dtb__168, dtb__169) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__170) -> false
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__171, dtb__172) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__173) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__174) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__175) -> false
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__176) -> false
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__177, dtb__178, dtb__179) -> false
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__180, dtb__181, dtb__182) -> false
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__183, dtb__184, dtb__185) -> false
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__186, dtb__187, dtb__188) -> false
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__189, dtb__190, dtb__191, dtb__192) -> false
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> false
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__198) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__199, dtb__200, dtb__201, dtb__202, dtb__203) -> false
  | _ -> failwith "DT: impossible branch"
)))

# 180 "Vuna/Ir/Simplify.vuna"
let v_betaOk = (fun (b : Vuna_dIr_dModel.t_IrBinder) (arg : Vuna_dIr_dModel.t_Ir) (body : Vuna_dIr_dModel.t_Ir) -> (if (v_isTrivial arg) then true else (if (v_isTotal arg) then (((v_usesBinder b) body) <= 1) else false)))

# 165 "Vuna/Ir/Simplify.vuna"
let v_rewriteBeta = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__204, dtb__205) -> (if (((v_betaOk dtb__204) mc4) mc3) then (let body1 = (((v_subst dtb__204) mc4) mc3) in (if (v_isEmpty dtb__205) then (B_dData_dMaybe.C_Maybe_Just ((if mc0 then (v_stripTopTail body1) else (Vuna_dIr_dTailMark.v_stripTail body1)))) else (B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__205, mc2, body1)))))) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 230 "Vuna/Ir/Simplify.vuna"
let rec v_pairsOk = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : (Vuna_dIr_dModel.t_IrBinder, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__206, dtb__207) -> (match dtb__206 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__208; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__209 } -> (if (if (v_isTrivial dtb__209) then true else (if (v_isTotal dtb__209) then (((v_usesBinder dtb__208) mc0) <= 1) else false)) then ((v_pairsOk mc0) dtb__207) else false)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 188 "Vuna/Ir/Simplify.vuna"
let v_rewriteKnownCase = (fun (fam : string) (ctor : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match (((v_findCtorAlt fam) ctor) alts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__210) -> (match ((v_zipKept (dtb__210).Vuna_dIr_dModel.f_IrAlt_irAltBinders) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__211) -> (if ((v_pairsOk (dtb__210).Vuna_dIr_dModel.f_IrAlt_irAltBody) dtb__211) then (B_dData_dMaybe.C_Maybe_Just (((v_substPairs dtb__211) (dtb__210).Vuna_dIr_dModel.f_IrAlt_irAltBody))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> (match (v_findCatchAll alts) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__212) -> (if (v_allTotal args) then (B_dData_dMaybe.C_Maybe_Just ((dtb__212).Vuna_dIr_dModel.f_IrAlt_irAltBody)) else B_dData_dMaybe.C_Maybe_Nothing)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 258 "Vuna/Ir/Simplify.vuna"
let rec v_droppedTotal = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__213, dtb__214) -> (if (mc1 = 0) then ((v_droppedTotal dtb__214) (0 - 1)) else (if (mc1 < 0) then (if (v_isTotal dtb__213) then ((v_droppedTotal dtb__214) (0 - 1)) else false) else ((v_droppedTotal dtb__214) (mc1 - 1))))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 241 "Vuna/Ir/Simplify.vuna"
let v_rewriteKnownProj = (fun (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (ctorFam : string) (projFam : string) (field : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (ctorFam <> projFam) then B_dData_dMaybe.C_Maybe_Nothing else (match ((Vuna_dIr_dFamilyShape.v_irRecordPosOf ((Vuna_dIr_dModel.v_irSharedRecordFieldsOf projFam) recs)) field) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__215) -> (match ((v_pickArg args) dtb__215) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__216) -> (if ((v_droppedTotal args) dtb__215) then (B_dData_dMaybe.C_Maybe_Just (dtb__216)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 266 "Vuna/Ir/Simplify.vuna"
let v_rewriteTrivialLet = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (scrut : Vuna_dIr_dModel.t_Ir) (body : Vuna_dIr_dModel.t_Ir) -> (let nd_uscrut3 = (v_keptBinders bs) in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__217, dtb__218) -> (match dtb__218 with
  | Core.C_List_Nil -> (if (v_isTrivial scrut) then (B_dData_dMaybe.C_Maybe_Just ((((v_subst dtb__217) scrut) body))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))

# 130 "Vuna/Ir/Simplify.vuna"
let v_rewrite = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : bool) (mc2 : Vuna_dIr_dModel.t_Ir) -> (match mc2 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__219, dtb__220, dtb__221, dtb__222, dtb__223) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__224) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__225, dtb__226, dtb__227, dtb__228, dtb__229) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__230, dtb__231, dtb__232, dtb__233) -> (match dtb__232 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__234, dtb__235, dtb__236, dtb__237) -> ((((v_rewriteKnownCase dtb__234) dtb__235) dtb__237) dtb__233)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__238, dtb__239, dtb__240) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__241) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__242, dtb__243, dtb__244) -> (match dtb__243 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__245, dtb__246, dtb__247) -> (((((v_rewriteBeta mc1) dtb__245) dtb__246) dtb__247) dtb__244)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__248, dtb__249, dtb__250) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__251, dtb__252, dtb__253) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__254, dtb__255) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__256, dtb__257, dtb__258, dtb__259) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__260, dtb__261, dtb__262, dtb__263) -> (match dtb__260 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__264, dtb__265, dtb__266, dtb__267) -> (((((v_rewriteKnownProj mc0) dtb__264) dtb__261) dtb__262) dtb__267)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__268, dtb__269, dtb__270, dtb__271) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__272) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__273) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__274) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__275) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__276) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__277) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__278) -> B_dData_dMaybe.C_Maybe_Nothing
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__279, dtb__280, dtb__281) -> (((v_rewriteTrivialLet dtb__279) dtb__280) dtb__281)
  | _ -> failwith "DT: impossible branch"
))

# 53 "Vuna/Ir/Simplify.vuna"
let rec v_simplify = (fun (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (tail : bool) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then ir else (let ir1 = ((((v_simplifyChildren recs) tail) (fuel - 1)) ir) in (match (((v_rewrite recs) tail) ir1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ir1
  | B_dData_dMaybe.C_Maybe_Just (dtb__282) -> ((((v_simplify recs) tail) (fuel - 1)) dtb__282)
  | _ -> failwith "DT: impossible branch"
))))
# 67 "Vuna/Ir/Simplify.vuna"
and v_simplifyChildren = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : bool) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_Ir) -> (match mc3 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__283, dtb__284, dtb__285, dtb__286, dtb__287) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__283, dtb__284, dtb__285, dtb__286, ((((v_simplify mc0) false) mc2) dtb__287)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__288) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_simplifyList mc0) mc2) dtb__288)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__289, dtb__290, dtb__291, dtb__292, dtb__293) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((((v_simplify mc0) false) mc2) dtb__289), dtb__290, ((((v_simplifyAltM mc0) mc1) mc2) dtb__291), ((((v_simplifyAltM mc0) mc1) mc2) dtb__292), ((((v_simplifyAltM mc0) mc1) mc2) dtb__293)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__294, dtb__295, dtb__296, dtb__297) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__294, dtb__295, ((((v_simplify mc0) false) mc2) dtb__296), ((((v_simplifyAlts mc0) mc1) mc2) dtb__297)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__298, dtb__299, dtb__300) -> (Vuna_dIr_dModel.C_Ir_IrIf (((((v_simplify mc0) false) mc2) dtb__298), ((((v_simplify mc0) mc1) mc2) dtb__299), ((((v_simplify mc0) mc1) mc2) dtb__300)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__301) -> (Vuna_dIr_dModel.C_Ir_IrTail (((((v_simplify mc0) true) mc2) dtb__301)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__302, dtb__303, dtb__304) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__302, ((((v_simplify mc0) false) mc2) dtb__303), ((((v_simplify mc0) false) mc2) dtb__304)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__305, dtb__306, dtb__307) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__305, dtb__306, ((((v_simplify mc0) true) mc2) dtb__307)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__308, dtb__309, dtb__310) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__308, ((((v_simplify mc0) false) mc2) dtb__309), ((((v_simplify mc0) mc1) mc2) dtb__310)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__311, dtb__312, dtb__313) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__311, dtb__312, ((((v_simplify mc0) mc1) mc2) dtb__313)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__314, dtb__315) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__314, (((v_simplifyList mc0) mc2) dtb__315)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__316, dtb__317, dtb__318, dtb__319) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((((v_simplify mc0) false) mc2) dtb__316), dtb__317, (((v_simplifyFields mc0) mc2) dtb__318), dtb__319))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__320, dtb__321, dtb__322, dtb__323) -> (Vuna_dIr_dModel.C_Ir_IrProj (((((v_simplify mc0) false) mc2) dtb__320), dtb__321, dtb__322, dtb__323))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__324, dtb__325, dtb__326, dtb__327) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__324, dtb__325, dtb__326, (((v_simplifyList mc0) mc2) dtb__327)))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__328) -> (Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__328))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__329) -> (Vuna_dIr_dModel.C_Ir_IrBool (dtb__329))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__330) -> (Vuna_dIr_dModel.C_Ir_IrStr (dtb__330))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__331) -> (Vuna_dIr_dModel.C_Ir_IrInt (dtb__331))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__332) -> (Vuna_dIr_dModel.C_Ir_IrRt (dtb__332))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__333) -> (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__333))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__334) -> (Vuna_dIr_dModel.C_Ir_IrVar (dtb__334))
  | _ -> failwith "DT: impossible branch"
))
# 105 "Vuna/Ir/Simplify.vuna"
and v_simplifyList = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__335, dtb__336) -> (Core.C_List__x58__x58_ (((((v_simplify mc0) false) mc1) dtb__335), (((v_simplifyList mc0) mc1) dtb__336)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 109 "Vuna/Ir/Simplify.vuna"
and v_simplifyFields = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) (mc2 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__337, dtb__338) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__337); B_dData_dTuple.f_Tuple2_t2_u1 = ((((v_simplify mc0) false) mc1) (B_dData_dTuple_dOps.v_secondOf dtb__337)) }, (((v_simplifyFields mc0) mc1) dtb__338)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 114 "Vuna/Ir/Simplify.vuna"
and v_simplifyAlts = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : bool) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc3 with
  | Core.C_List__x58__x58_ (dtb__339, dtb__340) -> (Core.C_List__x58__x58_ (((((v_simplifyAlt mc0) mc1) mc2) dtb__339), ((((v_simplifyAlts mc0) mc1) mc2) dtb__340)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))
# 119 "Vuna/Ir/Simplify.vuna"
and v_simplifyAlt = (fun (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (tail : bool) (fuel : int) (alt : Vuna_dIr_dModel.t_IrAlt) -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (alt).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (alt).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((((v_simplify recs) tail) fuel) (alt).Vuna_dIr_dModel.f_IrAlt_irAltBody) })
# 123 "Vuna/Ir/Simplify.vuna"
and v_simplifyAltM = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : bool) (mc2 : int) (mc3 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc3 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__341) -> (B_dData_dMaybe.C_Maybe_Just (((((v_simplifyAlt mc0) mc1) mc2) dtb__341)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 39 "Vuna/Ir/Simplify.vuna"
let v_simplifyDef = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__342, dtb__343, dtb__344, dtb__345, dtb__346, dtb__347, dtb__348, dtb__349) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__342, dtb__343, dtb__344, dtb__345, ((((v_simplify mc0) true) (v_fuelOf dtb__346)) dtb__346), dtb__347, dtb__348, dtb__349))
  | _ -> failwith "DT: impossible branch"
))

# 35 "Vuna/Ir/Simplify.vuna"
let[@tail_mod_cons] rec v_simplifyDefs = (fun (mc0 : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> (Core.C_List__x58__x58_ (((v_simplifyDef mc0) dtb__350), ((v_simplifyDefs mc0) dtb__351)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 48 "Vuna/Ir/Simplify.vuna"
let v_simplifyIr = (fun (recs : (string, (int, string) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> ((((v_simplify recs) true) fuel) ir))

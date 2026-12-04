open Vuna_runtime
# 19 "Vuna/Ir/Synthetic.vuna"
let rec v_applyAllIr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (match mc1 with
  | B_dData_dList.C_List__x58__x58_ (dtb__0, dtb__1) -> ((v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrApp (B_dData_dMaybe.C_Maybe_Nothing, mc0, dtb__0))) dtb__1)
  | B_dData_dList.C_List_Nil -> mc0
  | _ -> failwith "DT: impossible branch"
))

# 24 "Vuna/Ir/Synthetic.vuna"
let v_backendBinderId = (fun (n : int) -> (0 - (200000000000000000 + n)))

# 28 "Vuna/Ir/Synthetic.vuna"
let v_effUnitBinder = { Vuna_dIr_dModel.f_IrBinder_irBinderId = (v_backendBinderId 1); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser ("effUnitArg")); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing }

# 32 "Vuna/Ir/Synthetic.vuna"
let v_effArgBinders = (fun (n : int) -> ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (v_backendBinderId (100 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("effArg" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) n)))

# 39 "Vuna/Ir/Synthetic.vuna"
let v_etaBinders = (fun (n : int) -> ((B_dData_dList.v_map (fun (i : int) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (v_backendBinderId (200 + i)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (("__eta" ^ (string_of_int i)))); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = B_dData_dMaybe.C_Maybe_Nothing })) ((B_dData_dList.v_range 0) n)))

# 47 "Vuna/Ir/Synthetic.vuna"
let v_effThunkIr = (fun (arity : int) (prim : Vuna_dIr_dModel.t_Ir) -> (let bs = (v_effArgBinders arity) in (let applied = ((v_applyAllIr prim) ((B_dData_dList.v_map (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Vuna_dIr_dModel.C_Ir_IrVar (b)))) bs)) in (let thunk = (Vuna_dIr_dModel.C_Ir_IrLam ((B_dData_dList.C_List__x58__x58_ (v_effUnitBinder, B_dData_dList.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, applied)) in (if (arity <= 0) then thunk else (Vuna_dIr_dModel.C_Ir_IrLam (bs, B_dData_dMaybe.C_Maybe_Nothing, thunk)))))))

# 61 "Vuna/Ir/Synthetic.vuna"
let rec v_effCaseToLet = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (let nd_uscrut2 = e in (match nd_uscrut2 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__2) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__3) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__4) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__5) -> e
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__6, dtb__7) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__8) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__9) -> e
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__10) -> e
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__11, dtb__12, dtb__13, dtb__14, dtb__15) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__11, dtb__12, dtb__13, dtb__14, ((v_effCaseToLet (fuel - 1)) dtb__15)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__16) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_effCaseToLetList (fuel - 1)) dtb__16)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__17, dtb__18, dtb__19) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_effCaseToLet (fuel - 1)) dtb__17), ((v_effCaseToLet (fuel - 1)) dtb__18), ((v_effCaseToLet (fuel - 1)) dtb__19)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__20) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_effCaseToLet (fuel - 1)) dtb__20)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__21, dtb__22, dtb__23) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__21, ((v_effCaseToLet (fuel - 1)) dtb__22), ((v_effCaseToLet (fuel - 1)) dtb__23)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__24, dtb__25, dtb__26) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__24, dtb__25, ((v_effCaseToLet (fuel - 1)) dtb__26)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__27, dtb__28, dtb__29) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__27, ((v_effCaseToLet (fuel - 1)) dtb__28), ((v_effCaseToLet (fuel - 1)) dtb__29)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__30, dtb__31, dtb__32) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__30, dtb__31, ((v_effCaseToLet (fuel - 1)) dtb__32)))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__33, dtb__34, dtb__35, dtb__36) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_effCaseToLet (fuel - 1)) dtb__33), dtb__34, ((v_effCaseToLetFields (fuel - 1)) dtb__35), dtb__36))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__37, dtb__38, dtb__39, dtb__40) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_effCaseToLet (fuel - 1)) dtb__37), dtb__38, dtb__39, dtb__40))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__41, dtb__42, dtb__43, dtb__44) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__41, dtb__42, dtb__43, ((v_effCaseToLetList (fuel - 1)) dtb__44)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__45, dtb__46, dtb__47, dtb__48, dtb__49) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_effCaseToLet (fuel - 1)) dtb__45), dtb__46, ((v_effCaseToLetAltM (fuel - 1)) dtb__47), ((v_effCaseToLetAltM (fuel - 1)) dtb__48), ((v_effCaseToLetAltM (fuel - 1)) dtb__49)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__50, dtb__51, dtb__52, dtb__53) -> (match dtb__53 with
  | B_dData_dList.C_List__x58__x58_ (dtb__54, dtb__55) -> (match dtb__54 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__56; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__57; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__58 } -> (match dtb__56 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__59) -> (match dtb__59 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 } -> (match dtb__55 with
  | B_dData_dList.C_List_Nil -> (if (if (dtb__60 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__61 = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (Vuna_dIr_dModel.C_Ir_IrLet (dtb__57, ((v_effCaseToLet (fuel - 1)) dtb__52), ((v_effCaseToLet (fuel - 1)) dtb__58))) else (Vuna_dIr_dModel.C_Ir_IrCase (dtb__50, dtb__51, ((v_effCaseToLet (fuel - 1)) dtb__52), (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__60; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__61 })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__57; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_effCaseToLet (fuel - 1)) dtb__58) }, B_dData_dList.C_List_Nil)))))
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__50, dtb__51, ((v_effCaseToLet (fuel - 1)) dtb__52), ((v_effCaseToLetAlts (fuel - 1)) dtb__53)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__50, dtb__51, ((v_effCaseToLet (fuel - 1)) dtb__52), ((v_effCaseToLetAlts (fuel - 1)) dtb__53)))
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__50, dtb__51, ((v_effCaseToLet (fuel - 1)) dtb__52), ((v_effCaseToLetAlts (fuel - 1)) dtb__53)))
)
  | _ -> failwith "DT: impossible branch"
))))
# 90 "Vuna/Ir/Synthetic.vuna"
and v_effCaseToLetList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir B_dData_dList.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__62, dtb__63) -> (B_dData_dList.C_List__x58__x58_ (((v_effCaseToLet (fuel - 1)) dtb__62), ((v_effCaseToLetList (fuel - 1)) dtb__63)))
  | _ -> failwith "DT: impossible branch"
)))
# 99 "Vuna/Ir/Synthetic.vuna"
and v_effCaseToLetFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 B_dData_dList.t_List) -> (if (fuel <= 0) then fs else (match fs with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__64, dtb__65) -> (B_dData_dList.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf dtb__64); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_effCaseToLet (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__64)) }, ((v_effCaseToLetFields (fuel - 1)) dtb__65)))
  | _ -> failwith "DT: impossible branch"
)))
# 108 "Vuna/Ir/Synthetic.vuna"
and v_effCaseToLetAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt B_dData_dList.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | B_dData_dList.C_List_Nil -> B_dData_dList.C_List_Nil
  | B_dData_dList.C_List__x58__x58_ (dtb__66, dtb__67) -> (B_dData_dList.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__66).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__66).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_effCaseToLet (fuel - 1)) (dtb__66).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_effCaseToLetAlts (fuel - 1)) dtb__67)))
  | _ -> failwith "DT: impossible branch"
)))
# 117 "Vuna/Ir/Synthetic.vuna"
and v_effCaseToLetAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__68) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__68).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__68).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_effCaseToLet (fuel - 1)) (dtb__68).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 126 "Vuna/Ir/Synthetic.vuna"
let v_effCaseToLetDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__69, dtb__70, dtb__71, dtb__72, dtb__73, dtb__74, dtb__75, dtb__76) -> (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__69, dtb__70, dtb__71, dtb__72, ((v_effCaseToLet (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__73)))) dtb__73), dtb__74, dtb__75, dtb__76))
  | _ -> mc0
))

# 138 "Vuna/Ir/Synthetic.vuna"
let rec v_stripRtLocs = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__77, dtb__78, dtb__79, dtb__80, dtb__81) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__77, dtb__78, dtb__79, dtb__80, (v_stripRtLocs dtb__81)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__82) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((B_dData_dList.v_map v_stripRtLocs) dtb__82)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__83, dtb__84, dtb__85, dtb__86, dtb__87) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((v_stripRtLocs dtb__83), dtb__84, (v_mapMaybeStripAlt dtb__85), (v_mapMaybeStripAlt dtb__86), (v_mapMaybeStripAlt dtb__87)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__88, dtb__89, dtb__90, dtb__91) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__88, dtb__89, (v_stripRtLocs dtb__90), ((B_dData_dList.v_map v_stripRtLocsAlt) dtb__91)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__92, dtb__93, dtb__94) -> (Vuna_dIr_dModel.C_Ir_IrIf ((v_stripRtLocs dtb__92), (v_stripRtLocs dtb__93), (v_stripRtLocs dtb__94)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__95) -> (Vuna_dIr_dModel.C_Ir_IrTail ((v_stripRtLocs dtb__95)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__96, dtb__97, dtb__98) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__96, (v_stripRtLocs dtb__97), (v_stripRtLocs dtb__98)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__99, dtb__100, dtb__101) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__99, dtb__100, (v_stripRtLocs dtb__101)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__102, dtb__103, dtb__104) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__102, (v_stripRtLocs dtb__103), (v_stripRtLocs dtb__104)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__105, dtb__106, dtb__107) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__105, dtb__106, (v_stripRtLocs dtb__107)))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, dtb__109) -> (match dtb__108 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__110) -> (match dtb__110 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtIrAt -> (match dtb__109 with
  | B_dData_dList.C_List__x58__x58_ (dtb__111, dtb__112) -> (match dtb__112 with
  | B_dData_dList.C_List__x58__x58_ (dtb__113, dtb__114) -> (match dtb__114 with
  | B_dData_dList.C_List__x58__x58_ (dtb__115, dtb__116) -> (match dtb__116 with
  | B_dData_dList.C_List__x58__x58_ (dtb__117, dtb__118) -> (match dtb__118 with
  | B_dData_dList.C_List_Nil -> (v_stripRtLocs dtb__117)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | _ -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__108, ((B_dData_dList.v_map v_stripRtLocs) dtb__109)))
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__119, dtb__120, dtb__121, dtb__122) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((v_stripRtLocs dtb__119), dtb__120, ((B_dData_dList.v_map (fun (p : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf (Obj.magic p)); B_dData_dTuple.f_Tuple2_t2_u1 = (v_stripRtLocs (B_dData_dTuple_dOps.v_secondOf (Obj.magic p))) })) dtb__121), dtb__122))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__123, dtb__124, dtb__125, dtb__126) -> (Vuna_dIr_dModel.C_Ir_IrProj ((v_stripRtLocs dtb__123), dtb__124, dtb__125, dtb__126))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__127, dtb__128, dtb__129, dtb__130) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__127, dtb__128, dtb__129, ((B_dData_dList.v_map v_stripRtLocs) dtb__130)))
  | _ -> mc0
))
# 161 "Vuna/Ir/Synthetic.vuna"
and v_stripRtLocsAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__131; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__132; Vuna_dIr_dModel.f_IrAlt_irAltBody = dtb__133 } -> { Vuna_dIr_dModel.f_IrAlt_irAltCtor = dtb__131; Vuna_dIr_dModel.f_IrAlt_irAltBinders = dtb__132; Vuna_dIr_dModel.f_IrAlt_irAltBody = (v_stripRtLocs dtb__133) }
  | _ -> failwith "DT: impossible branch"
))
# 165 "Vuna/Ir/Synthetic.vuna"
and v_mapMaybeStripAlt = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__134) -> (B_dData_dMaybe.C_Maybe_Just ((v_stripRtLocsAlt dtb__134)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 183 "Vuna/Ir/Synthetic.vuna"
let v_stripDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> d
  | B_dData_dMaybe.C_Maybe_Just (dtb__135) -> (Vuna_dIr_dModel.C_IrDef_IrDef ((Vuna_dIr_dModel.v_irDefName d), (Vuna_dIr_dModel.v_irDefArity d), (Vuna_dIr_dModel.v_irDefDeps d), (Vuna_dIr_dModel.v_irDefTy d), (v_stripRtLocs dtb__135), (Vuna_dIr_dModel.v_irDefRecValueOk d), (Vuna_dIr_dModel.v_irDefInitGuard d), (Vuna_dIr_dModel.v_irDefSpan d)))
  | _ -> failwith "DT: impossible branch"
))

# 179 "Vuna/Ir/Synthetic.vuna"
let v_stripGroup = (fun (mc0 : Vuna_dIr_dModel.t_IrGroup) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = dtb__136; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = dtb__137 } -> { Vuna_dIr_dModel.f_IrGroup_irGroupIsRec = dtb__136; Vuna_dIr_dModel.f_IrGroup_irGroupDefs = ((B_dData_dList.v_map v_stripDef) dtb__137) }
  | _ -> failwith "DT: impossible branch"
))

# 199 "Vuna/Ir/Synthetic.vuna"
let v_stripEntry = (fun (mc0 : Vuna_dIr_dModel.t_IrEntry B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__138) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrEntry_irEntryShow = (v_stripRtLocs (Vuna_dIr_dModel.v_irEntryShowOf dtb__138)); Vuna_dIr_dModel.f_IrEntry_irEntryMain = (Vuna_dIr_dModel.v_irEntryMainOf dtb__138); Vuna_dIr_dModel.f_IrEntry_irEntryIsAction = (Vuna_dIr_dModel.v_irEntryIsActionOf dtb__138); Vuna_dIr_dModel.f_IrEntry_irEntryRunMain = (Vuna_dIr_dModel.v_irEntryRunMainOf dtb__138); Vuna_dIr_dModel.f_IrEntry_irEntryHandlers = (Vuna_dIr_dModel.v_irEntryHandlersOf dtb__138); Vuna_dIr_dModel.f_IrEntry_irEntryRowTags = (Vuna_dIr_dModel.v_irEntryRowTagsOf dtb__138) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Ir/Synthetic.vuna"
let v_stripUnit = (fun (mc0 : Vuna_dIr_dModel.t_IrUnit) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = dtb__139; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = dtb__140; Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = dtb__141; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = dtb__142; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = dtb__143 } -> { Vuna_dIr_dModel.f_IrUnit_irUnitTyDecls = dtb__139; Vuna_dIr_dModel.f_IrUnit_irUnitGroups = ((B_dData_dList.v_map v_stripGroup) dtb__140); Vuna_dIr_dModel.f_IrUnit_irUnitHasListFamily = dtb__141; Vuna_dIr_dModel.f_IrUnit_irUnitTypeRefs = dtb__142; Vuna_dIr_dModel.f_IrUnit_irUnitEntry = (v_stripEntry dtb__143) }
  | _ -> failwith "DT: impossible branch"
))

# 170 "Vuna/Ir/Synthetic.vuna"
let v_stripRtLocsProgram = (fun (mc0 : Vuna_dIr_dModel.t_IrProgram) -> (match mc0 with
  | { Vuna_dIr_dModel.f_IrProgram_irProgShared = dtb__144; Vuna_dIr_dModel.f_IrProgram_irProgUnit = dtb__145 } -> { Vuna_dIr_dModel.f_IrProgram_irProgShared = dtb__144; Vuna_dIr_dModel.f_IrProgram_irProgUnit = (v_stripUnit dtb__145) }
  | _ -> failwith "DT: impossible branch"
))

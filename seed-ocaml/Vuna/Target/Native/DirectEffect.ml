open Vuna_runtime
type t_ClauseClone = { f_ClauseClone_ccFrom : string; f_ClauseClone_ccDef : Vuna_dIr_dModel.t_IrDef; f_ClauseClone_ccAnswer : bool }
and t_Wrapper = { f_Wrapper_wrBinders : Vuna_dIr_dModel.t_IrBinder Core.t_List; f_Wrapper_wrBody : Vuna_dIr_dModel.t_Ir }
and t_HandlerArgs = { f_HandlerArgs_haKeyId : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haNameId : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haRet : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haComp : Vuna_dIr_dModel.t_Ir }
and t_ClauseInfo = { f_ClauseInfo_ciBody : Vuna_dIr_dModel.t_Ir; f_ClauseInfo_ciAnswer : bool }
and t_ClauseRewrite = { f_ClauseRewrite_crBody : Vuna_dIr_dModel.t_Ir; f_ClauseRewrite_crUses : int; f_ClauseRewrite_crNonTail : bool }
and t_ListRewrite = { f_ListRewrite_lrItems : Vuna_dIr_dModel.t_Ir Core.t_List; f_ListRewrite_lrUses : int; f_ListRewrite_lrNonTail : bool }
and t_FieldsRewrite = { f_FieldsRewrite_frItems : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List; f_FieldsRewrite_frUses : int; f_FieldsRewrite_frNonTail : bool }
and t_AltsRewrite = { f_AltsRewrite_asItems : Vuna_dIr_dModel.t_IrAlt Core.t_List; f_AltsRewrite_asUses : int; f_AltsRewrite_asNonTail : bool }
and t_AltRewrite = { f_AltRewrite_atAlt : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe; f_AltRewrite_atUses : int; f_AltRewrite_atNonTail : bool }

# 30 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_directEffectIdBase = 400000000000000000

# 34 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_freshBinderAt = (fun (n : int) (name : string) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (v_directEffectIdBase + n)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (name)); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) })

# 50 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_cloneNameBump = (fun (g : string) (used : string Core.t_List) (fuel : int) -> (if (fuel <= 0) then (String.concat "" [g; "@dclause"; (string_of_int 1000)]) else (let cand = (String.concat "" [g; "@dclause"; (string_of_int fuel)]) in (if ((B_dData_dList.v_memName cand) used) then (((v_cloneNameBump g) used) (fuel - 1)) else cand))))

# 42 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_cloneNameOf = (fun (g : string) (used : string Core.t_List) -> (let base = (g ^ "@dclause") in (if ((B_dData_dList.v_memName base) used) then (((v_cloneNameBump g) used) 1000) else base)))

# 61 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__0) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findDefByName mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 177 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_cloneFromOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccFrom)

# 181 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_cloneDefOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccDef)

# 185 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_cloneAnswerOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccAnswer)

# 229 "app/Vuna/Target/Native/DirectEffect.vuna"
let[@tail_mod_cons] rec v_dedupeNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((B_dData_dList.v_memName dtb__2) dtb__3) then (v_dedupeNames dtb__3) else (Core.C_List__x58__x58_ (dtb__2, (v_dedupeNames dtb__3))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 234 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupClone = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (if ((v_cloneFromOf dtb__4) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__4)) else ((v_lookupClone dtb__5) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 289 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isScalarBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | _ -> false
)
  | _ -> false
)))

# 305 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupWrapper = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (if (dtb__9 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__10)) else ((v_lookupWrapper dtb__8) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 310 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_zipBinderArgs = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__11, dtb__12) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__13, dtb__14) -> (match ((v_zipBinderArgs dtb__12) dtb__14) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__15) -> (B_dData_dMaybe.C_Maybe_Just ((Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (dtb__11).Vuna_dIr_dModel.f_IrBinder_irBinderId; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__13 }, dtb__15))))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__16, dtb__17) -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just (Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 320 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupArg = (fun (mc0 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__20; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__21 } -> (if (dtb__20 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__21)) else ((v_lookupArg dtb__19) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 325 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_substArgs = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__22) -> (match ((v_lookupArg env) (dtb__22).Vuna_dIr_dModel.f_IrBinder_irBinderId) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__23) -> dtb__23
  | B_dData_dMaybe.C_Maybe_Nothing -> e
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__24, dtb__25, dtb__26, dtb__27) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__24, dtb__25, dtb__26, (((v_substArgsList (fuel - 1)) env) dtb__27)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__28, dtb__29, dtb__30, dtb__31) -> (Vuna_dIr_dModel.C_Ir_IrProj ((((v_substArgs (fuel - 1)) env) dtb__28), dtb__29, dtb__30, dtb__31))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__32, dtb__33, dtb__34, dtb__35) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd ((((v_substArgs (fuel - 1)) env) dtb__32), dtb__33, (((v_substArgsFields (fuel - 1)) env) dtb__34), dtb__35))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__36, dtb__37) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__36, (((v_substArgsList (fuel - 1)) env) dtb__37)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__38, dtb__39, dtb__40) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__38, dtb__39, (((v_substArgs (fuel - 1)) env) dtb__40)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__41, dtb__42, dtb__43) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__41, (((v_substArgs (fuel - 1)) env) dtb__42), (((v_substArgs (fuel - 1)) env) dtb__43)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__44, dtb__45, dtb__46) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__44, dtb__45, (((v_substArgs (fuel - 1)) env) dtb__46)))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__47, dtb__48, dtb__49) -> (Vuna_dIr_dModel.C_Ir_IrApp (dtb__47, (((v_substArgs (fuel - 1)) env) dtb__48), (((v_substArgs (fuel - 1)) env) dtb__49)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__50) -> (Vuna_dIr_dModel.C_Ir_IrTail ((((v_substArgs (fuel - 1)) env) dtb__50)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__51, dtb__52, dtb__53) -> (Vuna_dIr_dModel.C_Ir_IrIf ((((v_substArgs (fuel - 1)) env) dtb__51), (((v_substArgs (fuel - 1)) env) dtb__52), (((v_substArgs (fuel - 1)) env) dtb__53)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__54, dtb__55, dtb__56, dtb__57) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__54, dtb__55, (((v_substArgs (fuel - 1)) env) dtb__56), (((v_substArgsAlts (fuel - 1)) env) dtb__57)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__58, dtb__59, dtb__60, dtb__61, dtb__62) -> (Vuna_dIr_dModel.C_Ir_IrNatCase ((((v_substArgs (fuel - 1)) env) dtb__58), dtb__59, (((v_substArgsAltM (fuel - 1)) env) dtb__60), (((v_substArgsAltM (fuel - 1)) env) dtb__61), (((v_substArgsAltM (fuel - 1)) env) dtb__62)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__63) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany ((((v_substArgsList (fuel - 1)) env) dtb__63)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__64, dtb__65, dtb__66, dtb__67, dtb__68) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__64, dtb__65, dtb__66, dtb__67, (((v_substArgs (fuel - 1)) env) dtb__68)))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__69) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__70) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__71) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__72) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__73) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__74) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 357 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsList = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (Core.C_List__x58__x58_ ((((v_substArgs (fuel - 1)) env) dtb__75), (((v_substArgsList (fuel - 1)) env) dtb__76)))
  | _ -> failwith "DT: impossible branch"
)))
# 367 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsFields = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_substArgs (fuel - 1)) env) dtb__80) }, (((v_substArgsFields (fuel - 1)) env) dtb__78)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 377 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsAlts = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substArgs (fuel - 1)) env) (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_substArgsAlts (fuel - 1)) env) dtb__82)))
  | _ -> failwith "DT: impossible branch"
)))
# 387 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsAltM = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substArgs (fuel - 1)) env) (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 557 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_irSizeOfList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> ((Vuna_dIr_dModel.v_irSize dtb__84) + (v_irSizeOfList dtb__85))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 397 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineAppIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__86) -> (match ((v_lookupWrapper ws) dtb__86) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (match ((v_zipBinderArgs (dtb__87).f_Wrapper_wrBinders) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (let body1 = (((v_substArgs (64 + (8 * ((Vuna_dIr_dModel.v_irSize (dtb__87).f_Wrapper_wrBody) + (v_irSizeOfList args))))) dtb__88) (dtb__87).f_Wrapper_wrBody) in (let q = (((v_inlineWrappersIn ws) (fuel - 1)) body1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf q); B_dData_dTuple.f_Tuple2_t2_u1 = true }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_inlineAppKids ws) (fuel - 1)) head) args)
  | _ -> failwith "DT: impossible branch"
)
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_inlineAppKids ws) (fuel - 1)) head) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((((v_inlineAppKids ws) (fuel - 1)) head) args)
)))))
# 418 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAppKids = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (let h = (((v_inlineWrappersIn ws) (fuel - 1)) head) in (let q = (((v_inlineListIn ws) (fuel - 1)) args) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf h)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf h) then true else (B_dData_dTuple_dOps.v_secondOf q)) })))
# 426 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineWrappersIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__89, dtb__90, dtb__91) -> (((v_inlineAppIn ws) (fuel - 1)) e)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__92, dtb__93, dtb__94, dtb__95) -> (let q = (((v_inlineListIn ws) (fuel - 1)) dtb__95) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__92, dtb__93, dtb__94, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__96, dtb__97, dtb__98, dtb__99) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__96) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf q), dtb__97, dtb__98, dtb__99)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__100, dtb__101, dtb__102, dtb__103) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__100) in (let r = (((v_inlineFieldsIn ws) (fuel - 1)) dtb__102) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf q), dtb__101, (B_dData_dTuple_dOps.v_firstOf r), dtb__103)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__104, dtb__105) -> (let q = (((v_inlineListIn ws) (fuel - 1)) dtb__105) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__104, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__106, dtb__107, dtb__108) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__108) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__106, dtb__107, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__109, dtb__110, dtb__111) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__110) in (let r = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__111) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__109, (B_dData_dTuple_dOps.v_firstOf q), (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__112, dtb__113, dtb__114) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__114) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__112, dtb__113, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__115) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__115) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__116, dtb__117, dtb__118) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__116) in (let r = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__117) in (let s = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__118) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf q), (B_dData_dTuple_dOps.v_firstOf r), (B_dData_dTuple_dOps.v_firstOf s))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (if (B_dData_dTuple_dOps.v_secondOf r) then true else (B_dData_dTuple_dOps.v_secondOf s))) })))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__119, dtb__120, dtb__121, dtb__122) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__121) in (let r = (((v_inlineAltsIn ws) (fuel - 1)) dtb__122) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__119, dtb__120, (B_dData_dTuple_dOps.v_firstOf q), (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__123, dtb__124, dtb__125, dtb__126, dtb__127) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__123) in (let r = (((v_inlineAltMIn ws) (fuel - 1)) dtb__125) in (let s = (((v_inlineAltMIn ws) (fuel - 1)) dtb__126) in (let t = (((v_inlineAltMIn ws) (fuel - 1)) dtb__127) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf q), dtb__124, (B_dData_dTuple_dOps.v_firstOf r), (B_dData_dTuple_dOps.v_firstOf s), (B_dData_dTuple_dOps.v_firstOf t))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (if (B_dData_dTuple_dOps.v_secondOf r) then true else (if (B_dData_dTuple_dOps.v_secondOf s) then true else (B_dData_dTuple_dOps.v_secondOf t)))) }))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__128) -> (let q = (((v_inlineListIn ws) (fuel - 1)) dtb__128) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__129, dtb__130, dtb__131, dtb__132, dtb__133) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__133) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__129, dtb__130, dtb__131, dtb__132, (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__134) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__135) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__136) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__137) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__138) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__139) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__140) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
)))
# 502 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineListIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = xs; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Core.C_List__x58__x58_ (dtb__141, dtb__142) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__141) in (let r = (((v_inlineListIn ws) (fuel - 1)) dtb__142) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)))
# 516 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineFieldsIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__143, dtb__144) -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__146) in (let r = (((v_inlineFieldsIn ws) (fuel - 1)) dtb__144) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf q) }, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))))
# 530 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAltsIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match alts with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Core.C_List__x58__x58_ (dtb__147, dtb__148) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltBody) in (let r = (((v_inlineAltsIn ws) (fuel - 1)) dtb__148) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf q) }, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)))
# 544 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAltMIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf q) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | _ -> failwith "DT: impossible branch"
)))

# 575 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_inlineDefOnce = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (let q = (((v_inlineWrappersIn mc0) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__154)))) dtb__154) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__150, dtb__151, dtb__152, dtb__153, (B_dData_dTuple_dOps.v_firstOf q), dtb__155, dtb__156, dtb__157)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | _ -> failwith "DT: impossible branch"
))

# 566 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineDefsOnceGo = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (let p = ((v_inlineDefOnce mc0) dtb__158) in (let q = (((v_inlineDefsOnceGo mc0) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), mc1))) dtb__159) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf q); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 562 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_inlineDefsOnce = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_inlineDefsOnceGo ws) Core.C_List_Nil) ds))

# 612 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isHandlerCombinator = (fun (n : string) -> (if (if (if (if (if (if (if (if (if (n = "Base.Effect.Core.handleCore") then true else (n = "Base.Effect.Core.handleCoreAt")) then true else (n = "Base.Effect.Core.handleCoreLin")) then true else (n = "Base.Effect.Core.handleWith")) then true else (n = "Base.Effect.Core.handleWithAt")) then true else (n = "Core.handleCoreId")) then true else (n = "Base.Effect.Core.handleCoreAtId")) then true else (n = "Base.Effect.Core.handleCoreLinId")) then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 633 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isExpandableCombinator = (fun (n : string) -> (if (if (if (if (n = "Core.handleCoreId") then true else (n = "Base.Effect.Core.handleCoreAtId")) then true else (n = "Base.Effect.Core.handleCoreLinId")) then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 663 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_opHIndex = (fun (name : string) -> (if (if (name = "Base.Effect.Core.handleWithId") then true else (name = "Base.Effect.Core.handleWithAtId")) then 6 else 5))

# 690 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_nthIr = (fun (i : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (i < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (i = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__160)) else ((v_nthIr (i - 1)) dtb__161))
  | _ -> failwith "DT: impossible branch"
)))

# 678 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_argIdsOf = (fun (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (if (name = "Base.Effect.Core.handleWithId") then true else (name = "Base.Effect.Core.handleWithAtId")) then (let nd_uscrut2 = { B_dData_dTuple.f_Tuple4_t4_u0 = ((v_nthIr 2) args); B_dData_dTuple.f_Tuple4_t4_u1 = ((v_nthIr 3) args); B_dData_dTuple.f_Tuple4_t4_u2 = ((v_nthIr 4) args); B_dData_dTuple.f_Tuple4_t4_u3 = ((v_nthIr 5) args) } in (match nd_uscrut2 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__162; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__163; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__164; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__165 } -> (match dtb__162 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__166) -> (match dtb__163 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__167) -> (match dtb__164 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__168) -> (match dtb__165 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__169) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HandlerArgs_haKeyId = dtb__167; f_HandlerArgs_haNameId = dtb__166; f_HandlerArgs_haRet = dtb__169; f_HandlerArgs_haComp = dtb__168 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
)) else (let nd_uscrut2 = { B_dData_dTuple.f_Tuple4_t4_u0 = ((v_nthIr 2) args); B_dData_dTuple.f_Tuple4_t4_u1 = ((v_nthIr 3) args); B_dData_dTuple.f_Tuple4_t4_u2 = ((v_nthIr 4) args); B_dData_dTuple.f_Tuple4_t4_u3 = ((v_nthIr 6) args) } in (match nd_uscrut2 with
  | { B_dData_dTuple.f_Tuple4_t4_u0 = dtb__170; B_dData_dTuple.f_Tuple4_t4_u1 = dtb__171; B_dData_dTuple.f_Tuple4_t4_u2 = dtb__172; B_dData_dTuple.f_Tuple4_t4_u3 = dtb__173 } -> (match dtb__170 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__174) -> (match dtb__171 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__175) -> (match dtb__172 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__176) -> (match dtb__173 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__177) -> (B_dData_dMaybe.C_Maybe_Just ({ f_HandlerArgs_haKeyId = dtb__174; f_HandlerArgs_haNameId = dtb__175; f_HandlerArgs_haRet = dtb__176; f_HandlerArgs_haComp = dtb__177 }))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> failwith "DT: impossible branch"
))))

# 706 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandle = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let u = ((v_freshBinderAt next) ("__dHandleU" ^ (string_of_int next))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dHandleF" ^ (string_of_int fN))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let body = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, body)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 2) }))))))

# 722 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleAnswer = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let uN = next in (let u = ((v_freshBinderAt uN) ("__dAnsU" ^ (string_of_int uN))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dAnsF" ^ (string_of_int fN))) in (let u2N = (next + 2) in (let u2 = ((v_freshBinderAt u2N) ("__dAnsU2" ^ (string_of_int u2N))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let innerBody = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in (let inner = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u2, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, innerBody)), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, inner)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 3) }))))))))))

# 700 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleFor = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) (mc6 : int) -> (if mc0 then ((((((v_buildHandleAnswer mc1) mc2) mc3) mc4) mc5) mc6) else ((((((v_buildHandle mc1) mc2) mc3) mc4) mc5) mc6)))

# 749 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isAnswerTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__179, dtb__180) -> (dtb__179 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 886 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isAbortResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__181) -> (match dtb__181 with
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__182) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__183) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__184, dtb__185) -> (dtb__184 <> Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 897 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_stripClauseWrap = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__186, dtb__187, dtb__188) -> (match dtb__187 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__189) -> (match dtb__189 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__190) -> (match dtb__190 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_stripClauseWrap dtb__188)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__191, dtb__192, dtb__193) -> (v_stripClauseWrap dtb__193)
  | _ -> mc0
))

# 112 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_globalClauseOf = (fun (opH : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__194) -> (Core.C_List__x58__x58_ (dtb__194, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 68 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGlobalsOf = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__195, dtb__196, dtb__197) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let inner = ((v_clauseGlobalsOfList (fuel - 1)) args) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__198) -> (if (if (v_isExpandableCombinator dtb__198) then ((B_dData_dList.v_length args) = 7) else false) then (match ((v_nthIr (v_opHIndex dtb__198)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__199) -> ((B_dData_dList.v_append (v_globalClauseOf dtb__199)) inner)
  | B_dData_dMaybe.C_Maybe_Nothing -> inner
  | _ -> failwith "DT: impossible branch"
) else inner)
  | _ -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) head)) inner)
)))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__200, dtb__201, dtb__202, dtb__203) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__203)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__204, dtb__205, dtb__206, dtb__207) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__204)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__208, dtb__209, dtb__210, dtb__211) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__208)) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__210))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__212, dtb__213) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__213)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__214, dtb__215, dtb__216) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__216)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__217, dtb__218, dtb__219) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__218)) ((v_clauseGlobalsOf (fuel - 1)) dtb__219))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__220, dtb__221, dtb__222) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__222)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__223) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__223)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__224, dtb__225, dtb__226) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__224)) ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__225)) ((v_clauseGlobalsOf (fuel - 1)) dtb__226)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__227, dtb__228, dtb__229, dtb__230) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__229)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__230))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__231, dtb__232, dtb__233, dtb__234, dtb__235) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__231)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__233)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__234)) ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__235))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__236) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__236)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__237, dtb__238, dtb__239, dtb__240, dtb__241) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__241)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__242) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__243) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__244) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__245) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__246) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__247) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__248) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 120 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__249, dtb__250) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__249)) ((v_clauseGlobalsOfList (fuel - 1)) dtb__250))
  | _ -> failwith "DT: impossible branch"
)))
# 131 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__251, dtb__252) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__251))) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__252))
  | _ -> failwith "DT: impossible branch"
)))
# 142 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__253, dtb__254) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (dtb__253).Vuna_dIr_dModel.f_IrAlt_irAltBody)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__254))
  | _ -> failwith "DT: impossible branch"
)))
# 153 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__255) -> ((v_clauseGlobalsOf (fuel - 1)) (dtb__255).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 164 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_clauseGlobalsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__256) -> ((v_clauseGlobalsOf (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__256)))) dtb__256)
  | _ -> failwith "DT: impossible branch"
))

# 907 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isRuntimeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased))

# 903 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_runtimeBindersOf = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter v_isRuntimeBinder) bs))

# 911 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isFunBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__257) -> (match dtb__257 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__258, dtb__259) -> true
  | _ -> false
)
  | _ -> false
)))

# 918 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isVarOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (x : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap x) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__260) -> ((Vuna_dIr_dModel.v_sameBinderId dtb__260) k)
  | _ -> false
))

# 959 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_addUses = (fun (a : int) (b : int) -> (if ((a + b) <= 1) then (B_dData_dMaybe.C_Maybe_Just ((a + b))) else B_dData_dMaybe.C_Maybe_Nothing))

# 963 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_maxUses = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 968 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_resumeArgsOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut5 = head in (match nd_uscrut5 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__261) -> (match dtb__261 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__262) -> (match dtb__262 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__263, dtb__264) -> (if ((v_isVarOf k) dtb__263) then (B_dData_dMaybe.C_Maybe_Just (dtb__264)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__265) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__265) k) then (B_dData_dMaybe.C_Maybe_Just (args)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))))

# 1415 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_residualContract = (fun (mc0 : Base_dRuntimeSym.t_IrRtContractSym) -> (match mc0 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
))

# 1388 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_residualExpr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__266) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__267) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__268) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__269) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__270) -> (match dtb__270 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__271) -> (v_residualContract dtb__271)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__272) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__273, dtb__274, dtb__275, dtb__276, dtb__277) -> (v_residualExpr dtb__277)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__278) -> (v_anyResidual dtb__278)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__279, dtb__280, dtb__281, dtb__282, dtb__283) -> (if (v_residualExpr dtb__279) then true else (if (v_residualAltM dtb__281) then true else (if (v_residualAltM dtb__282) then true else (v_residualAltM dtb__283))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__284, dtb__285, dtb__286, dtb__287) -> (if (v_residualExpr dtb__286) then true else (v_anyResidualAlts dtb__287))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__288, dtb__289, dtb__290) -> (if (v_residualExpr dtb__288) then true else (if (v_residualExpr dtb__289) then true else (v_residualExpr dtb__290)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__291) -> (v_residualExpr dtb__291)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__292, dtb__293, dtb__294) -> (if (v_residualExpr dtb__293) then true else (v_residualExpr dtb__294))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__295, dtb__296, dtb__297) -> (v_residualExpr dtb__297)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__298, dtb__299, dtb__300) -> (if (v_residualExpr dtb__299) then true else (v_residualExpr dtb__300))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__301, dtb__302, dtb__303) -> (v_residualExpr dtb__303)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__304, dtb__305, dtb__306, dtb__307) -> (if (v_residualExpr dtb__304) then true else (v_anyResidualFields dtb__306))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__308, dtb__309, dtb__310, dtb__311) -> (v_residualExpr dtb__308)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__312, dtb__313, dtb__314, dtb__315) -> (v_anyResidual dtb__315)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__316, dtb__317) -> (match dtb__316 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__318) -> (if (v_residualContract dtb__318) then true else (v_anyResidual dtb__317))
  | _ -> (v_anyResidual dtb__317)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__319) -> (v_isHandlerCombinator dtb__319)
  | _ -> failwith "DT: impossible branch"
))
# 1422 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidual = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__320, dtb__321) -> (if (v_residualExpr dtb__320) then true else (v_anyResidual dtb__321))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1427 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__322, dtb__323) -> (if (v_residualExpr (B_dData_dTuple_dOps.v_secondOf dtb__322)) then true else (v_anyResidualFields dtb__323))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1432 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__324, dtb__325) -> (if (v_residualExpr (dtb__324).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyResidualAlts dtb__325))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1437 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_residualAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__326) -> (v_residualExpr (dtb__326).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1379 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_anyDefResidual = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__327, dtb__328) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__327) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_anyDefResidual dtb__328)
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (if (v_residualExpr dtb__329) then true else (v_anyDefResidual dtb__328))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1445 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_usesBinder = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then 0 else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__330) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__330) k) then 1 else 0)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__331, dtb__332, dtb__333, dtb__334) -> (((v_usesList (fuel - 1)) k) dtb__334)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__335, dtb__336, dtb__337, dtb__338) -> (((v_usesBinder (fuel - 1)) k) dtb__335)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__339, dtb__340, dtb__341, dtb__342) -> ((((v_usesBinder (fuel - 1)) k) dtb__339) + (((v_usesFields (fuel - 1)) k) dtb__341))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__343, dtb__344) -> (((v_usesList (fuel - 1)) k) dtb__344)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__345, dtb__346, dtb__347) -> (((v_usesBinder (fuel - 1)) k) dtb__347)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__348, dtb__349, dtb__350) -> ((((v_usesBinder (fuel - 1)) k) dtb__349) + (((v_usesBinder (fuel - 1)) k) dtb__350))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__351, dtb__352, dtb__353) -> (((v_usesBinder (fuel - 1)) k) dtb__353)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__354, dtb__355, dtb__356) -> ((((v_usesBinder (fuel - 1)) k) dtb__355) + (((v_usesBinder (fuel - 1)) k) dtb__356))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__357) -> (((v_usesBinder (fuel - 1)) k) dtb__357)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__358, dtb__359, dtb__360) -> ((((v_usesBinder (fuel - 1)) k) dtb__358) + ((((v_usesBinder (fuel - 1)) k) dtb__359) + (((v_usesBinder (fuel - 1)) k) dtb__360)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__361, dtb__362, dtb__363, dtb__364) -> ((((v_usesBinder (fuel - 1)) k) dtb__363) + (((v_usesAlts (fuel - 1)) k) dtb__364))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__365, dtb__366, dtb__367, dtb__368, dtb__369) -> ((((v_usesBinder (fuel - 1)) k) dtb__365) + ((((v_usesAltM (fuel - 1)) k) dtb__367) + ((((v_usesAltM (fuel - 1)) k) dtb__368) + (((v_usesAltM (fuel - 1)) k) dtb__369))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__370) -> (((v_usesList (fuel - 1)) k) dtb__370)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__371, dtb__372, dtb__373, dtb__374, dtb__375) -> (((v_usesBinder (fuel - 1)) k) dtb__375)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__376) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__377) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__378) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__379) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__380) -> 0
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__381) -> 0
  | _ -> failwith "DT: impossible branch"
)))
# 1474 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__382, dtb__383) -> ((((v_usesBinder (fuel - 1)) k) dtb__382) + (((v_usesList (fuel - 1)) k) dtb__383))
  | _ -> failwith "DT: impossible branch"
)))
# 1484 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__384, dtb__385) -> ((((v_usesBinder (fuel - 1)) k) (B_dData_dTuple_dOps.v_secondOf dtb__384)) + (((v_usesFields (fuel - 1)) k) dtb__385))
  | _ -> failwith "DT: impossible branch"
)))
# 1494 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesAlts = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__386, dtb__387) -> ((((v_usesBinder (fuel - 1)) k) (dtb__386).Vuna_dIr_dModel.f_IrAlt_irAltBody) + (((v_usesAlts (fuel - 1)) k) dtb__387))
  | _ -> failwith "DT: impossible branch"
)))
# 1504 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesAltM = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__388) -> (((v_usesBinder (fuel - 1)) k) (dtb__388).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 281 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_allForwardable = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__389, dtb__390) -> (let n = (((v_usesBinder (64 + (8 * (Vuna_dIr_dModel.v_irSize mc1)))) dtb__389) mc1) in (if (if (n <= 1) then true else (if (v_isScalarBinder dtb__389) then (n <= 4) else false)) then ((v_allForwardable dtb__390) mc1) else false))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 261 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrapperOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (match dtb__391 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__392, dtb__393, dtb__394) -> (let rbs = (v_runtimeBindersOf dtb__392) in (let p = (Vuna_dIr_dAnalysis.v_flattenApp dtb__394) in (match (B_dData_dTuple_dOps.v_firstOf p) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__395) -> (if (if (v_isHandlerCombinator dtb__395) then ((v_allForwardable rbs) dtb__394) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_Wrapper_wrBinders = rbs; f_Wrapper_wrBody = dtb__394 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 297 "app/Vuna/Target/Native/DirectEffect.vuna"
let[@tail_mod_cons] rec v_collectWrappers = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__396, dtb__397) -> (match (v_wrapperOfDef dtb__396) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__398) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__396); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__398 }, (v_collectWrappers dtb__397)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectWrappers dtb__397)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 582 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineWrappers = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then defs else (let ws = (v_collectWrappers defs) in (let p = ((v_inlineDefsOnce ws) defs) in (if (B_dData_dTuple_dOps.v_secondOf p) then ((v_inlineWrappers (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) else defs)))))

# 806 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_betaReduceAll = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__399, dtb__400, dtb__401) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let h = ((v_betaReduceAll (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((v_betaReduceList (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match h with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__402, dtb__403, dtb__404) -> (match ((v_zipBinderArgs (v_runtimeBindersOf dtb__402)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__405) -> (if ((v_allForwardable (v_runtimeBindersOf dtb__402)) dtb__404) then ((v_betaReduceAll (fuel - 1)) (((v_substArgs (64 + (8 * ((Vuna_dIr_dModel.v_irSize dtb__404) + (v_irSizeOfList args))))) dtb__405) dtb__404)) else ((Vuna_dIr_dSynthetic.v_applyAllIr h) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__406, dtb__407, dtb__408, dtb__409) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__406, dtb__407, dtb__408, ((v_betaReduceList (fuel - 1)) dtb__409)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__410, dtb__411, dtb__412, dtb__413) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_betaReduceAll (fuel - 1)) dtb__410), dtb__411, dtb__412, dtb__413))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__414, dtb__415, dtb__416, dtb__417) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_betaReduceAll (fuel - 1)) dtb__414), dtb__415, ((v_betaReduceFields (fuel - 1)) dtb__416), dtb__417))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__418, dtb__419) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__418, ((v_betaReduceList (fuel - 1)) dtb__419)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__420, dtb__421, dtb__422) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__420, dtb__421, ((v_betaReduceAll (fuel - 1)) dtb__422)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__423, dtb__424, dtb__425) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__423, ((v_betaReduceAll (fuel - 1)) dtb__424), ((v_betaReduceAll (fuel - 1)) dtb__425)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__426, dtb__427, dtb__428) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__426, dtb__427, ((v_betaReduceAll (fuel - 1)) dtb__428)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__429) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_betaReduceAll (fuel - 1)) dtb__429)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__430, dtb__431, dtb__432) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_betaReduceAll (fuel - 1)) dtb__430), ((v_betaReduceAll (fuel - 1)) dtb__431), ((v_betaReduceAll (fuel - 1)) dtb__432)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__433, dtb__434, dtb__435, dtb__436) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__433, dtb__434, ((v_betaReduceAll (fuel - 1)) dtb__435), ((v_betaReduceAlts (fuel - 1)) dtb__436)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__437, dtb__438, dtb__439, dtb__440, dtb__441) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_betaReduceAll (fuel - 1)) dtb__437), dtb__438, ((v_betaReduceAltM (fuel - 1)) dtb__439), ((v_betaReduceAltM (fuel - 1)) dtb__440), ((v_betaReduceAltM (fuel - 1)) dtb__441)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__442) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_betaReduceList (fuel - 1)) dtb__442)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__443, dtb__444, dtb__445, dtb__446, dtb__447) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__443, dtb__444, dtb__445, dtb__446, ((v_betaReduceAll (fuel - 1)) dtb__447)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__448) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__449) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__450) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__451) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__452) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__453) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__454) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 845 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__455, dtb__456) -> (Core.C_List__x58__x58_ (((v_betaReduceAll (fuel - 1)) dtb__455), ((v_betaReduceList (fuel - 1)) dtb__456)))
  | _ -> failwith "DT: impossible branch"
)))
# 855 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (let nd_uscrut2 = fs in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__457, dtb__458) -> (match dtb__457 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__459; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__460 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__459; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_betaReduceAll (fuel - 1)) dtb__460) }, ((v_betaReduceFields (fuel - 1)) dtb__458)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 865 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__461, dtb__462) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__461).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__461).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__461).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_betaReduceAlts (fuel - 1)) dtb__462)))
  | _ -> failwith "DT: impossible branch"
)))
# 875 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__463) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__463).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__463).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__463).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 925 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_kFreeAt = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> ((((v_usesBinder fuel) k) e) = 0))

# 985 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGo = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__464) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__464) k) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__465) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__466) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__467) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__468) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__469) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__470) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__471, dtb__472, dtb__473) -> ((((v_clauseApp (fuel - 1)) isTail) k) e)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__474, dtb__475, dtb__476) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__475) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__477) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__476) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__478) -> (match ((v_addUses (dtb__477).f_ClauseRewrite_crUses) (dtb__478).f_ClauseRewrite_crUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__479) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__474, (dtb__477).f_ClauseRewrite_crBody, (dtb__478).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__479; f_ClauseRewrite_crNonTail = (if (dtb__477).f_ClauseRewrite_crNonTail then true else (dtb__478).f_ClauseRewrite_crNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__480, dtb__481, dtb__482) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__480) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__483) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__481) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__484) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__482) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__485) -> (match ((v_addUses (dtb__483).f_ClauseRewrite_crUses) ((v_maxUses (dtb__484).f_ClauseRewrite_crUses) (dtb__485).f_ClauseRewrite_crUses)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__486) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrIf ((dtb__483).f_ClauseRewrite_crBody, (dtb__484).f_ClauseRewrite_crBody, (dtb__485).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__486; f_ClauseRewrite_crNonTail = (if (dtb__483).f_ClauseRewrite_crNonTail then true else (if (dtb__484).f_ClauseRewrite_crNonTail then true else (dtb__485).f_ClauseRewrite_crNonTail)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__487, dtb__488, dtb__489, dtb__490) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__489) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__491) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__490) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__492) -> (match ((v_addUses (dtb__491).f_ClauseRewrite_crUses) (dtb__492).f_AltsRewrite_asUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__493) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__487, dtb__488, (dtb__491).f_ClauseRewrite_crBody, (dtb__492).f_AltsRewrite_asItems)); f_ClauseRewrite_crUses = dtb__493; f_ClauseRewrite_crNonTail = (if (dtb__491).f_ClauseRewrite_crNonTail then true else (dtb__492).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__494, dtb__495, dtb__496, dtb__497, dtb__498) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__494) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__499) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__496) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__500) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__497) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__501) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__498) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__502) -> (match ((v_addUses (dtb__499).f_ClauseRewrite_crUses) ((v_maxUses (dtb__500).f_AltRewrite_atUses) ((v_maxUses (dtb__501).f_AltRewrite_atUses) (dtb__502).f_AltRewrite_atUses))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__503) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrNatCase ((dtb__499).f_ClauseRewrite_crBody, dtb__495, (dtb__500).f_AltRewrite_atAlt, (dtb__501).f_AltRewrite_atAlt, (dtb__502).f_AltRewrite_atAlt)); f_ClauseRewrite_crUses = dtb__503; f_ClauseRewrite_crNonTail = (if (dtb__499).f_ClauseRewrite_crNonTail then true else (if (dtb__500).f_AltRewrite_atNonTail then true else (if (dtb__501).f_AltRewrite_atNonTail then true else (dtb__502).f_AltRewrite_atNonTail))) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__504, dtb__505, dtb__506) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__506) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__507) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__504, dtb__505, (dtb__507).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__507).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__507).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__508) -> (match ((((v_clauseGo (fuel - 1)) true) k) dtb__508) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__509) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrTail ((dtb__509).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__509).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__509).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__510, dtb__511, dtb__512, dtb__513) -> (match (((v_clauseList (fuel - 1)) k) dtb__513) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__514) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__510, dtb__511, dtb__512, (dtb__514).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__514).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__514).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__515, dtb__516, dtb__517, dtb__518) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__515) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__519) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrProj ((dtb__519).f_ClauseRewrite_crBody, dtb__516, dtb__517, dtb__518)); f_ClauseRewrite_crUses = (dtb__519).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__519).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__520, dtb__521, dtb__522, dtb__523) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__520) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__524) -> (match (((v_clauseFields (fuel - 1)) k) dtb__522) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__525) -> (match ((v_addUses (dtb__524).f_ClauseRewrite_crUses) (dtb__525).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__526) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((dtb__524).f_ClauseRewrite_crBody, dtb__521, (dtb__525).f_FieldsRewrite_frItems, dtb__523)); f_ClauseRewrite_crUses = dtb__526; f_ClauseRewrite_crNonTail = (if (dtb__524).f_ClauseRewrite_crNonTail then true else (dtb__525).f_FieldsRewrite_frNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__527) -> (match (((v_clauseList (fuel - 1)) k) dtb__527) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((dtb__528).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__528).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__528).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__529, dtb__530) -> (match (((v_clauseList (fuel - 1)) k) dtb__530) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__531) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__529, (dtb__531).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__531).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__531).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__532, dtb__533, dtb__534) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__535, dtb__536, dtb__537, dtb__538, dtb__539) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)))
# 1087 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseApp = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (match ((v_resumeArgsOf k) e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__540) -> (let nd_uscrut6 = dtb__540 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__541, dtb__542) -> (match dtb__542 with
  | Core.C_List_Nil -> (if (((v_kFreeAt (fuel - 1)) k) dtb__541) then (let sym = (if isTail then Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume else Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt) in (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (sym)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (k)), (Core.C_List__x58__x58_ (dtb__541, Core.C_List_Nil)))))); f_ClauseRewrite_crUses = 1; f_ClauseRewrite_crNonTail = (Core.v_not isTail) }))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_clauseListApp (fuel - 1)) k) e)
  | _ -> failwith "DT: impossible branch"
))
# 1103 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseListApp = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match ((((v_clauseGo (fuel - 1)) false) k) head) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (match (((v_clauseList (fuel - 1)) k) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__544) -> (match ((v_addUses (dtb__543).f_ClauseRewrite_crUses) (dtb__544).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__545) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = ((Vuna_dIr_dSynthetic.v_applyAllIr (dtb__543).f_ClauseRewrite_crBody) (dtb__544).f_ListRewrite_lrItems); f_ClauseRewrite_crUses = dtb__545; f_ClauseRewrite_crNonTail = (if (dtb__543).f_ClauseRewrite_crNonTail then true else (dtb__544).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1122 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = Core.C_List_Nil; f_ListRewrite_lrUses = 0; f_ListRewrite_lrNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__546, dtb__547) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__546) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (match (((v_clauseList (fuel - 1)) k) dtb__547) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__549) -> (match ((v_addUses (dtb__548).f_ClauseRewrite_crUses) (dtb__549).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__550) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = (Core.C_List__x58__x58_ ((dtb__548).f_ClauseRewrite_crBody, (dtb__549).f_ListRewrite_lrItems)); f_ListRewrite_lrUses = dtb__550; f_ListRewrite_lrNonTail = (if (dtb__548).f_ClauseRewrite_crNonTail then true else (dtb__549).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1141 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__551, dtb__552) -> (match dtb__551 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__553; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__554 } -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__554) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__555) -> (match (((v_clauseFields (fuel - 1)) k) dtb__552) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__556) -> (match ((v_addUses (dtb__555).f_ClauseRewrite_crUses) (dtb__556).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__557) -> (B_dData_dMaybe.C_Maybe_Just ({ f_FieldsRewrite_frItems = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__553; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__555).f_ClauseRewrite_crBody }, (dtb__556).f_FieldsRewrite_frItems)); f_FieldsRewrite_frUses = dtb__557; f_FieldsRewrite_frNonTail = (if (dtb__555).f_ClauseRewrite_crNonTail then true else (dtb__556).f_FieldsRewrite_frNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_FieldsRewrite_frItems = Core.C_List_Nil; f_FieldsRewrite_frUses = 0; f_FieldsRewrite_frNonTail = false }))
  | _ -> failwith "DT: impossible branch"
))))
# 1160 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAlts = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match alts with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = Core.C_List_Nil; f_AltsRewrite_asUses = 0; f_AltsRewrite_asNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__558, dtb__559) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__558).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__560) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__559) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__561) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__558).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__558).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__560).f_ClauseRewrite_crBody }, (dtb__561).f_AltsRewrite_asItems)); f_AltsRewrite_asUses = ((v_maxUses (dtb__560).f_ClauseRewrite_crUses) (dtb__561).f_AltsRewrite_asUses); f_AltsRewrite_asNonTail = (if (dtb__560).f_ClauseRewrite_crNonTail then true else (dtb__561).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1176 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAltM = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = B_dData_dMaybe.C_Maybe_Nothing; f_AltRewrite_atUses = 0; f_AltRewrite_atNonTail = false }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__562) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__562).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__562).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__562).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__563).f_ClauseRewrite_crBody })); f_AltRewrite_atUses = (dtb__563).f_ClauseRewrite_crUses; f_AltRewrite_atNonTail = (dtb__563).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 798 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_transformAnswerBare = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_IrBinder) (body : Vuna_dIr_dModel.t_Ir) -> (match ((((v_clauseGo (64 + (8 * (Vuna_dIr_dModel.v_irSize body)))) false) k) body) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (dtb__564).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = true }))
  | _ -> failwith "DT: impossible branch"
))

# 780 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_transformAnswerClause = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_IrBinder) (body : Vuna_dIr_dModel.t_Ir) -> (let body1 = ((v_betaReduceAll (64 + (8 * (Vuna_dIr_dModel.v_irSize body)))) body) in (let nd_uscrut5 = (v_stripClauseWrap body1) in (match nd_uscrut5 with
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__565, dtb__566, dtb__567, dtb__568) -> (match dtb__568 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__569 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__571, dtb__572, dtb__573) -> (match dtb__570 with
  | Core.C_List_Nil -> (let nd_uscrut17 = (v_runtimeBindersOf dtb__571) in (match nd_uscrut17 with
  | Core.C_List__x58__x58_ (dtb__574, dtb__575) -> (match dtb__575 with
  | Core.C_List_Nil -> (if (if (dtb__565 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__566 = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (match ((((v_clauseGo (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__573)))) false) k) dtb__573) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__576) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__565, dtb__566, dtb__567, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__571, dtb__572, (dtb__576).f_ClauseRewrite_crBody)), Core.C_List_Nil)))))); f_ClauseInfo_ciAnswer = true }))
  | _ -> failwith "DT: impossible branch"
) else ((((v_transformAnswerBare bs) rt) k) body1))
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
)
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
))
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
)
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
)
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
)
  | _ -> ((((v_transformAnswerBare bs) rt) k) body1)
))))

# 758 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_transformClause = (fun (opH0 : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH0) with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__577, dtb__578, dtb__579) -> (let nd_uscrut4 = (v_runtimeBindersOf dtb__577) in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__580, dtb__581) -> (match dtb__581 with
  | Core.C_List__x58__x58_ (dtb__582, dtb__583) -> (match dtb__583 with
  | Core.C_List_Nil -> (if (Core.v_not (v_isFunBinder dtb__582)) then B_dData_dMaybe.C_Maybe_Nothing else (if (v_isAnswerTy dtb__578) then ((((v_transformAnswerClause dtb__577) dtb__578) dtb__582) dtb__579) else (match ((((v_clauseGo (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__579)))) true) dtb__582) dtb__579) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (if ((dtb__584).f_ClauseRewrite_crUses = 0) then (if (v_isAbortResult dtb__578) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__577, dtb__578, (dtb__584).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (if (dtb__584).f_ClauseRewrite_crNonTail then (if (v_isAbortResult dtb__578) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__577, dtb__578, (dtb__584).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__577, dtb__578, (dtb__584).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false }))))
  | _ -> failwith "DT: impossible branch"
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))

# 198 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_collectClauseClonesGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc3 : t_ClauseClone Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__585, dtb__586) -> (match ((v_findDefByName dtb__585) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__586) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__587) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__587) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__586) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__588) -> (match (v_transformClause dtb__588) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__586) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__589) -> (let name = ((v_cloneNameOf dtb__585) mc1) in (let clone = (Vuna_dIr_dModel.C_IrDef_IrDef (name, (Vuna_dIr_dModel.v_irDefArity dtb__587), (Vuna_dIr_dModel.v_irDefDeps dtb__587), (Vuna_dIr_dModel.v_irDefTy dtb__587), (dtb__589).f_ClauseInfo_ciBody, (Vuna_dIr_dModel.v_irDefRecValueOk dtb__587), (Vuna_dIr_dModel.v_irDefInitGuard dtb__587), (Vuna_dIr_dModel.v_irDefSpan dtb__587))) in ((((v_collectClauseClonesGo dtb__586) (Core.C_List__x58__x58_ (name, mc1))) mc2) (Core.C_List__x58__x58_ ({ f_ClauseClone_ccFrom = dtb__585; f_ClauseClone_ccDef = clone; f_ClauseClone_ccAnswer = (dtb__589).f_ClauseInfo_ciAnswer }, mc3)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 190 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_collectClauseClones = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let globals = (v_dedupeNames ((B_dData_dList.v_concatMap v_clauseGlobalsOfDef) defs)) in (let used = ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs) in ((((v_collectClauseClonesGo globals) used) defs) Core.C_List_Nil))))

# 239 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_expandOpH = (fun (clones : t_ClauseClone Core.t_List) (opH0 : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH0) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__590) -> (match ((v_lookupClone clones) dtb__590) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrGlobal ((Vuna_dIr_dModel.v_irDefName (v_cloneDefOf dtb__591)))); f_ClauseInfo_ciAnswer = (v_cloneAnswerOf dtb__591) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> (v_transformClause opH0)
))

# 645 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_expandHandlerCall = (fun (clones : t_ClauseClone Core.t_List) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (next : int) -> (if (Core.v_not (v_isExpandableCombinator name)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((B_dData_dList.v_length args) <> 7) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_nthIr (v_opHIndex name)) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__592) -> (match ((v_expandOpH clones) dtb__592) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__593) -> (match ((v_argIdsOf name) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__594) -> (B_dData_dMaybe.C_Maybe_Just ((((((((v_buildHandleFor (dtb__593).f_ClauseInfo_ciAnswer) (dtb__594).f_HandlerArgs_haKeyId) (dtb__594).f_HandlerArgs_haNameId) (dtb__594).f_HandlerArgs_haRet) (dtb__593).f_ClauseInfo_ciBody) (dtb__594).f_HandlerArgs_haComp) next)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1212 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteExpr = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = e in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__595) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__596) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__597) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__598) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__599) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__600) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__601) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__602, dtb__603) -> (match dtb__602 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__604) -> (match dtb__604 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__603) with
  | dtb__605 -> (let nd_uscrut9 = (B_dData_dTuple_dOps.v_firstOf dtb__605) in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__606, dtb__607) -> (match dtb__607 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__606, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__605) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__605))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__605) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__605))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__605) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__603) with
  | dtb__608 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__602, (B_dData_dTuple_dOps.v_firstOf dtb__608))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__608) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__603) with
  | dtb__609 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__602, (B_dData_dTuple_dOps.v_firstOf dtb__609))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__609) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__610, dtb__611, dtb__612, dtb__613, dtb__614) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__614) with
  | dtb__615 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__610, dtb__611, dtb__612, dtb__613, (B_dData_dTuple_dOps.v_firstOf dtb__615))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__615) }
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__616) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__616) with
  | dtb__617 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf dtb__617))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__617) }
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__618, dtb__619, dtb__620, dtb__621, dtb__622) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__618) with
  | dtb__623 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__623)) dtb__620) with
  | dtb__624 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__624)) dtb__621) with
  | dtb__625 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__625)) dtb__622) with
  | dtb__626 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf dtb__623), dtb__619, (B_dData_dTuple_dOps.v_firstOf dtb__624), (B_dData_dTuple_dOps.v_firstOf dtb__625), (B_dData_dTuple_dOps.v_firstOf dtb__626))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__626) }
)
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__627, dtb__628, dtb__629, dtb__630) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__629) with
  | dtb__631 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__631)) dtb__630) with
  | dtb__632 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__627, dtb__628, (B_dData_dTuple_dOps.v_firstOf dtb__631), (B_dData_dTuple_dOps.v_firstOf dtb__632))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__632) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__633, dtb__634, dtb__635) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__633) with
  | dtb__636 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__636)) dtb__634) with
  | dtb__637 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__637)) dtb__635) with
  | dtb__638 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf dtb__636), (B_dData_dTuple_dOps.v_firstOf dtb__637), (B_dData_dTuple_dOps.v_firstOf dtb__638))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__638) }
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__639) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__639) with
  | dtb__640 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf dtb__640))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__640) }
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__641, dtb__642, dtb__643) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__643) with
  | dtb__644 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__641, dtb__642, (B_dData_dTuple_dOps.v_firstOf dtb__644))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__644) }
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__645, dtb__646, dtb__647) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__646) with
  | dtb__648 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__648)) dtb__647) with
  | dtb__649 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__645, (B_dData_dTuple_dOps.v_firstOf dtb__648), (B_dData_dTuple_dOps.v_firstOf dtb__649))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__649) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__650, dtb__651, dtb__652) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__652) with
  | dtb__653 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__650, dtb__651, (B_dData_dTuple_dOps.v_firstOf dtb__653))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__653) }
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__654, dtb__655, dtb__656, dtb__657) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__654) with
  | dtb__658 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__658)) dtb__656) with
  | dtb__659 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf dtb__658), dtb__655, (B_dData_dTuple_dOps.v_firstOf dtb__659), dtb__657)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__659) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__660, dtb__661, dtb__662, dtb__663) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__660) with
  | dtb__664 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf dtb__664), dtb__661, dtb__662, dtb__663)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__664) }
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__665, dtb__666, dtb__667, dtb__668) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__668) with
  | dtb__669 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__665, dtb__666, dtb__667, (B_dData_dTuple_dOps.v_firstOf dtb__669))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__669) }
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__670, dtb__671, dtb__672) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args0 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut11 = head in (match nd_uscrut11 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__673) -> (match dtb__673 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__674) -> (match dtb__674 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__675 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__675) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__676, dtb__677) -> (match dtb__677 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__676, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__675)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__675)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__678 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__678) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__679, dtb__680) -> (match dtb__680 with
  | Core.C_List__x58__x58_ (dtb__681, dtb__682) -> (match dtb__682 with
  | Core.C_List__x58__x58_ (dtb__683, dtb__684) -> (match dtb__684 with
  | Core.C_List__x58__x58_ (dtb__685, dtb__686) -> (match dtb__686 with
  | Core.C_List__x58__x58_ (dtb__687, dtb__688) -> (match dtb__688 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform)), (Core.C_List__x58__x58_ (dtb__683, (Core.C_List__x58__x58_ (dtb__685, (Core.C_List__x58__x58_ (dtb__687, Core.C_List_Nil)))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__678)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__689 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__689)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__689) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__690 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__690)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__690) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__691) -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__692 -> (match ((((v_expandHandlerCall clones) dtb__691) (B_dData_dTuple_dOps.v_firstOf dtb__692)) (B_dData_dTuple_dOps.v_secondOf dtb__692)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__693) -> dtb__693
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__691))) (B_dData_dTuple_dOps.v_firstOf dtb__692)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__692) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) head) with
  | dtb__694 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__694)) args0) with
  | dtb__695 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf dtb__694)) (B_dData_dTuple_dOps.v_firstOf dtb__695)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__695) }
)
)
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 1322 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteList = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = xs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__696, dtb__697) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__696) with
  | dtb__698 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__698)) dtb__697) with
  | dtb__699 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf dtb__698), (B_dData_dTuple_dOps.v_firstOf dtb__699))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__699) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1336 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteFields = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = fs in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__700, dtb__701) -> (match dtb__700 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__702; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__703 } -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__703) with
  | dtb__704 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__704)) dtb__701) with
  | dtb__705 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__702; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf dtb__704) }, (B_dData_dTuple_dOps.v_firstOf dtb__705))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__705) }
)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | _ -> failwith "DT: impossible branch"
))))
# 1350 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAlts = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match alts with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__706, dtb__707) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__706).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__708 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__708)) dtb__707) with
  | dtb__709 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__706).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__706).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__708) }, (B_dData_dTuple_dOps.v_firstOf dtb__709))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__709) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1364 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAltM = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | B_dData_dMaybe.C_Maybe_Just (dtb__710) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__710).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__711 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__710).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__710).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__711) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__711) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 1205 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDef = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__712, dtb__713, dtb__714, dtb__715, dtb__716, dtb__717, dtb__718, dtb__719) -> (let p = ((((v_rewriteExpr mc0) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__716)))) mc1) dtb__716) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__712, dtb__713, dtb__714, dtb__715, (B_dData_dTuple_dOps.v_firstOf p), dtb__717, dtb__718, dtb__719)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))

# 1196 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteDefsGo = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__720, dtb__721) -> (let p = (((v_rewriteDef mc0) mc1) dtb__720) in (let q = (((v_rewriteDefsGo mc0) (B_dData_dTuple_dOps.v_secondOf p)) dtb__721) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1192 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDefs = (fun (clones : t_ClauseClone Core.t_List) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dTuple_dOps.v_firstOf (((v_rewriteDefsGo clones) 0) ds)))

# 597 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lowerFromSeeds = (fun (seeds : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let inlined = ((v_inlineWrappers 16) defs) in (let clonePairs = (v_collectClauseClones inlined) in (let rewritten = ((v_rewriteDefs clonePairs) inlined) in (let withClones = ((B_dData_dList.v_append rewritten) ((B_dData_dList.v_map v_cloneDefOf) clonePairs)) in (let reach1 = ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds) withClones) in (if (v_anyDefResidual reach1) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (reach1)))))))))

# 171 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccFrom = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__722; f_ClauseClone_ccDef = dtb__723; f_ClauseClone_ccAnswer = dtb__724 } -> dtb__722
  | _ -> failwith "DT: impossible branch"
))

# 172 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccDef = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__725; f_ClauseClone_ccDef = dtb__726; f_ClauseClone_ccAnswer = dtb__727 } -> dtb__726
  | _ -> failwith "DT: impossible branch"
))

# 173 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccAnswer = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__728; f_ClauseClone_ccDef = dtb__729; f_ClauseClone_ccAnswer = dtb__730 } -> dtb__730
  | _ -> failwith "DT: impossible branch"
))

# 256 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrBinders = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__731; f_Wrapper_wrBody = dtb__732 } -> dtb__731
  | _ -> failwith "DT: impossible branch"
))

# 257 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrBody = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__733; f_Wrapper_wrBody = dtb__734 } -> dtb__734
  | _ -> failwith "DT: impossible branch"
))

# 671 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haKeyId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__735; f_HandlerArgs_haNameId = dtb__736; f_HandlerArgs_haRet = dtb__737; f_HandlerArgs_haComp = dtb__738 } -> dtb__735
  | _ -> failwith "DT: impossible branch"
))

# 672 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haNameId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__739; f_HandlerArgs_haNameId = dtb__740; f_HandlerArgs_haRet = dtb__741; f_HandlerArgs_haComp = dtb__742 } -> dtb__740
  | _ -> failwith "DT: impossible branch"
))

# 673 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haRet = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__743; f_HandlerArgs_haNameId = dtb__744; f_HandlerArgs_haRet = dtb__745; f_HandlerArgs_haComp = dtb__746 } -> dtb__745
  | _ -> failwith "DT: impossible branch"
))

# 674 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haComp = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__747; f_HandlerArgs_haNameId = dtb__748; f_HandlerArgs_haRet = dtb__749; f_HandlerArgs_haComp = dtb__750 } -> dtb__750
  | _ -> failwith "DT: impossible branch"
))

# 744 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ciBody = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__751; f_ClauseInfo_ciAnswer = dtb__752 } -> dtb__751
  | _ -> failwith "DT: impossible branch"
))

# 745 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ciAnswer = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__753; f_ClauseInfo_ciAnswer = dtb__754 } -> dtb__754
  | _ -> failwith "DT: impossible branch"
))

# 929 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crBody = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__755; f_ClauseRewrite_crUses = dtb__756; f_ClauseRewrite_crNonTail = dtb__757 } -> dtb__755
  | _ -> failwith "DT: impossible branch"
))

# 930 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crUses = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__758; f_ClauseRewrite_crUses = dtb__759; f_ClauseRewrite_crNonTail = dtb__760 } -> dtb__759
  | _ -> failwith "DT: impossible branch"
))

# 931 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crNonTail = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__761; f_ClauseRewrite_crUses = dtb__762; f_ClauseRewrite_crNonTail = dtb__763 } -> dtb__763
  | _ -> failwith "DT: impossible branch"
))

# 935 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrItems = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__764; f_ListRewrite_lrUses = dtb__765; f_ListRewrite_lrNonTail = dtb__766 } -> dtb__764
  | _ -> failwith "DT: impossible branch"
))

# 936 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrUses = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__767; f_ListRewrite_lrUses = dtb__768; f_ListRewrite_lrNonTail = dtb__769 } -> dtb__768
  | _ -> failwith "DT: impossible branch"
))

# 937 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrNonTail = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__770; f_ListRewrite_lrUses = dtb__771; f_ListRewrite_lrNonTail = dtb__772 } -> dtb__772
  | _ -> failwith "DT: impossible branch"
))

# 941 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frItems = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__773; f_FieldsRewrite_frUses = dtb__774; f_FieldsRewrite_frNonTail = dtb__775 } -> dtb__773
  | _ -> failwith "DT: impossible branch"
))

# 942 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frUses = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__776; f_FieldsRewrite_frUses = dtb__777; f_FieldsRewrite_frNonTail = dtb__778 } -> dtb__777
  | _ -> failwith "DT: impossible branch"
))

# 943 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frNonTail = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__779; f_FieldsRewrite_frUses = dtb__780; f_FieldsRewrite_frNonTail = dtb__781 } -> dtb__781
  | _ -> failwith "DT: impossible branch"
))

# 947 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asItems = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__782; f_AltsRewrite_asUses = dtb__783; f_AltsRewrite_asNonTail = dtb__784 } -> dtb__782
  | _ -> failwith "DT: impossible branch"
))

# 948 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asUses = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__785; f_AltsRewrite_asUses = dtb__786; f_AltsRewrite_asNonTail = dtb__787 } -> dtb__786
  | _ -> failwith "DT: impossible branch"
))

# 949 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asNonTail = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__788; f_AltsRewrite_asUses = dtb__789; f_AltsRewrite_asNonTail = dtb__790 } -> dtb__790
  | _ -> failwith "DT: impossible branch"
))

# 953 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atAlt = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__791; f_AltRewrite_atUses = dtb__792; f_AltRewrite_atNonTail = dtb__793 } -> dtb__791
  | _ -> failwith "DT: impossible branch"
))

# 954 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atUses = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__794; f_AltRewrite_atUses = dtb__795; f_AltRewrite_atNonTail = dtb__796 } -> dtb__795
  | _ -> failwith "DT: impossible branch"
))

# 955 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atNonTail = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__797; f_AltRewrite_atUses = dtb__798; f_AltRewrite_atNonTail = dtb__799 } -> dtb__799
  | _ -> failwith "DT: impossible branch"
))

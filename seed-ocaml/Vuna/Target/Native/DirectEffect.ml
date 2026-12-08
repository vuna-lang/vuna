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
let v_coreHandlerNames = (Core.C_List__x58__x58_ ("Core.handleCore", (Core.C_List__x58__x58_ ("Core.handleCoreAt", (Core.C_List__x58__x58_ ("Core.handleCoreLin", (Core.C_List__x58__x58_ ("Core.handleWith", (Core.C_List__x58__x58_ ("Core.handleWithAt", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCore", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreAt", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreLin", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWith", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithAt", Core.C_List_Nil))))))))))))))))))))

# 628 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_coreHandlerIdNames = (Core.C_List__x58__x58_ ("Core.handleCoreId", (Core.C_List__x58__x58_ ("Core.handleCoreAtId", (Core.C_List__x58__x58_ ("Core.handleCoreLinId", (Core.C_List__x58__x58_ ("Core.handleWithId", (Core.C_List__x58__x58_ ("Core.handleWithAtId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreAtId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreLinId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithAtId", Core.C_List_Nil))))))))))))))))))))

# 645 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isHandlerCombinator = (fun (n : string) -> (if ((B_dData_dList.v_memName n) v_coreHandlerNames) then true else ((B_dData_dList.v_memName n) v_coreHandlerIdNames)))

# 649 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isExpandableCombinator = (fun (n : string) -> ((B_dData_dList.v_memName n) v_coreHandlerIdNames))

# 653 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isWithHandler = (fun (n : string) -> (if (if (if (n = "Core.handleWithId") then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Core.handleWithAtId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 681 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_opHIndex = (fun (name : string) -> (if (v_isWithHandler name) then 6 else 5))

# 704 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_nthIr = (fun (i : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (i < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (i = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__160)) else ((v_nthIr (i - 1)) dtb__161))
  | _ -> failwith "DT: impossible branch"
)))

# 692 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_argIdsOf = (fun (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (v_isWithHandler name) then (let nd_uscrut2 = { B_dData_dTuple.f_Tuple4_t4_u0 = ((v_nthIr 2) args); B_dData_dTuple.f_Tuple4_t4_u1 = ((v_nthIr 3) args); B_dData_dTuple.f_Tuple4_t4_u2 = ((v_nthIr 4) args); B_dData_dTuple.f_Tuple4_t4_u3 = ((v_nthIr 5) args) } in (match nd_uscrut2 with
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

# 720 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandle = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let u = ((v_freshBinderAt next) ("__dHandleU" ^ (string_of_int next))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dHandleF" ^ (string_of_int fN))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let body = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, body)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 2) }))))))

# 736 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleAnswer = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let uN = next in (let u = ((v_freshBinderAt uN) ("__dAnsU" ^ (string_of_int uN))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dAnsF" ^ (string_of_int fN))) in (let u2N = (next + 2) in (let u2 = ((v_freshBinderAt u2N) ("__dAnsU2" ^ (string_of_int u2N))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let innerBody = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in (let inner = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u2, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, innerBody)), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, inner)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 3) }))))))))))

# 714 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleFor = (fun (mc0 : bool) (mc1 : Vuna_dIr_dModel.t_Ir) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) (mc6 : int) -> (if mc0 then ((((((v_buildHandleAnswer mc1) mc2) mc3) mc4) mc5) mc6) else ((((((v_buildHandle mc1) mc2) mc3) mc4) mc5) mc6)))

# 763 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isAnswerTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__179, dtb__180) -> (dtb__179 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 773 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_peelFun = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__181, dtb__182) -> (v_peelFun dtb__182)
  | _ -> mc0
))

# 768 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_resultTyOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (B_dData_dMaybe.C_Maybe_Just ((v_peelFun dtb__183)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 779 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_defIsAnswer = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (v_isAnswerTy (v_resultTyOf (Vuna_dIr_dModel.v_irDefTy d))))

# 1013 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isAbortResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__184) -> (match dtb__184 with
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__185) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__186) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__187, dtb__188) -> (dtb__187 <> Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 1024 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_stripClauseWrap = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__189, dtb__190, dtb__191) -> (match dtb__190 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__192) -> (match dtb__192 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__193) -> (match dtb__193 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_stripClauseWrap dtb__191)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__194, dtb__195, dtb__196) -> (v_stripClauseWrap dtb__196)
  | _ -> mc0
))

# 112 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_globalClauseOf = (fun (opH : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__197) -> (Core.C_List__x58__x58_ (dtb__197, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 68 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGlobalsOf = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__198, dtb__199, dtb__200) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let inner = ((v_clauseGlobalsOfList (fuel - 1)) args) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__201) -> (if (if (v_isExpandableCombinator dtb__201) then ((B_dData_dList.v_length args) = 7) else false) then (match ((v_nthIr (v_opHIndex dtb__201)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__202) -> ((B_dData_dList.v_append (v_globalClauseOf dtb__202)) inner)
  | B_dData_dMaybe.C_Maybe_Nothing -> inner
  | _ -> failwith "DT: impossible branch"
) else inner)
  | _ -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) head)) inner)
)))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__203, dtb__204, dtb__205, dtb__206) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__206)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__207, dtb__208, dtb__209, dtb__210) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__207)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__211, dtb__212, dtb__213, dtb__214) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__211)) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__213))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__215, dtb__216) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__216)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__217, dtb__218, dtb__219) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__219)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__220, dtb__221, dtb__222) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__221)) ((v_clauseGlobalsOf (fuel - 1)) dtb__222))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__223, dtb__224, dtb__225) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__225)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__226) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__226)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__227, dtb__228, dtb__229) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__227)) ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__228)) ((v_clauseGlobalsOf (fuel - 1)) dtb__229)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__230, dtb__231, dtb__232, dtb__233) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__232)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__233))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__234, dtb__235, dtb__236, dtb__237, dtb__238) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__234)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__236)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__237)) ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__238))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__239) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__239)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__240, dtb__241, dtb__242, dtb__243, dtb__244) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__244)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__245) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__246) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__247) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__248) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__249) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__250) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__251) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 120 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__252, dtb__253) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__252)) ((v_clauseGlobalsOfList (fuel - 1)) dtb__253))
  | _ -> failwith "DT: impossible branch"
)))
# 131 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__254, dtb__255) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__254))) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__255))
  | _ -> failwith "DT: impossible branch"
)))
# 142 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__256, dtb__257) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (dtb__256).Vuna_dIr_dModel.f_IrAlt_irAltBody)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__257))
  | _ -> failwith "DT: impossible branch"
)))
# 153 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__258) -> ((v_clauseGlobalsOf (fuel - 1)) (dtb__258).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 164 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_clauseGlobalsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__259) -> ((v_clauseGlobalsOf (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__259)))) dtb__259)
  | _ -> failwith "DT: impossible branch"
))

# 1034 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isRuntimeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased))

# 1030 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_runtimeBindersOf = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter v_isRuntimeBinder) bs))

# 1038 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isFunBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__260) -> (match dtb__260 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__261, dtb__262) -> true
  | _ -> false
)
  | _ -> false
)))

# 1045 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_isVarOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (x : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap x) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__263) -> ((Vuna_dIr_dModel.v_sameBinderId dtb__263) k)
  | _ -> false
))

# 1086 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_addUses = (fun (a : int) (b : int) -> (if ((a + b) <= 1) then (B_dData_dMaybe.C_Maybe_Just ((a + b))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1090 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_maxUses = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 1095 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_resumeArgsOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut5 = head in (match nd_uscrut5 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__264) -> (match dtb__264 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__265) -> (match dtb__265 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__266, dtb__267) -> (if ((v_isVarOf k) dtb__266) then (B_dData_dMaybe.C_Maybe_Just (dtb__267)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__268) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__268) k) then (B_dData_dMaybe.C_Maybe_Just (args)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))))

# 1542 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_residualContract = (fun (mc0 : Base_dRuntimeSym.t_IrRtContractSym) -> (match mc0 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
))

# 1515 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_residualExpr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__269) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__270) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__271) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__272) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__273) -> (match dtb__273 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__274) -> (v_residualContract dtb__274)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__275) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__276, dtb__277, dtb__278, dtb__279, dtb__280) -> (v_residualExpr dtb__280)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__281) -> (v_anyResidual dtb__281)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__282, dtb__283, dtb__284, dtb__285, dtb__286) -> (if (v_residualExpr dtb__282) then true else (if (v_residualAltM dtb__284) then true else (if (v_residualAltM dtb__285) then true else (v_residualAltM dtb__286))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__287, dtb__288, dtb__289, dtb__290) -> (if (v_residualExpr dtb__289) then true else (v_anyResidualAlts dtb__290))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__291, dtb__292, dtb__293) -> (if (v_residualExpr dtb__291) then true else (if (v_residualExpr dtb__292) then true else (v_residualExpr dtb__293)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__294) -> (v_residualExpr dtb__294)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__295, dtb__296, dtb__297) -> (if (v_residualExpr dtb__296) then true else (v_residualExpr dtb__297))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__298, dtb__299, dtb__300) -> (v_residualExpr dtb__300)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__301, dtb__302, dtb__303) -> (if (v_residualExpr dtb__302) then true else (v_residualExpr dtb__303))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__304, dtb__305, dtb__306) -> (v_residualExpr dtb__306)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__307, dtb__308, dtb__309, dtb__310) -> (if (v_residualExpr dtb__307) then true else (v_anyResidualFields dtb__309))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__311, dtb__312, dtb__313, dtb__314) -> (v_residualExpr dtb__311)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__315, dtb__316, dtb__317, dtb__318) -> (v_anyResidual dtb__318)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__319, dtb__320) -> (match dtb__319 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__321) -> (if (v_residualContract dtb__321) then true else (v_anyResidual dtb__320))
  | _ -> (v_anyResidual dtb__320)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__322) -> (v_isHandlerCombinator dtb__322)
  | _ -> failwith "DT: impossible branch"
))
# 1549 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidual = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__323, dtb__324) -> (if (v_residualExpr dtb__323) then true else (v_anyResidual dtb__324))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1554 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__325, dtb__326) -> (if (v_residualExpr (B_dData_dTuple_dOps.v_secondOf dtb__325)) then true else (v_anyResidualFields dtb__326))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1559 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__327, dtb__328) -> (if (v_residualExpr (dtb__327).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyResidualAlts dtb__328))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1564 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_residualAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__329) -> (v_residualExpr (dtb__329).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1506 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_anyDefResidual = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__330, dtb__331) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__330) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_anyDefResidual dtb__331)
  | B_dData_dMaybe.C_Maybe_Just (dtb__332) -> (if (v_residualExpr dtb__332) then true else (v_anyDefResidual dtb__331))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1572 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_usesBinder = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then 0 else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__333) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__333) k) then 1 else 0)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__334, dtb__335, dtb__336, dtb__337) -> (((v_usesList (fuel - 1)) k) dtb__337)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__338, dtb__339, dtb__340, dtb__341) -> (((v_usesBinder (fuel - 1)) k) dtb__338)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__342, dtb__343, dtb__344, dtb__345) -> ((((v_usesBinder (fuel - 1)) k) dtb__342) + (((v_usesFields (fuel - 1)) k) dtb__344))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__346, dtb__347) -> (((v_usesList (fuel - 1)) k) dtb__347)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__348, dtb__349, dtb__350) -> (((v_usesBinder (fuel - 1)) k) dtb__350)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__351, dtb__352, dtb__353) -> ((((v_usesBinder (fuel - 1)) k) dtb__352) + (((v_usesBinder (fuel - 1)) k) dtb__353))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__354, dtb__355, dtb__356) -> (((v_usesBinder (fuel - 1)) k) dtb__356)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__357, dtb__358, dtb__359) -> ((((v_usesBinder (fuel - 1)) k) dtb__358) + (((v_usesBinder (fuel - 1)) k) dtb__359))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__360) -> (((v_usesBinder (fuel - 1)) k) dtb__360)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__361, dtb__362, dtb__363) -> ((((v_usesBinder (fuel - 1)) k) dtb__361) + ((((v_usesBinder (fuel - 1)) k) dtb__362) + (((v_usesBinder (fuel - 1)) k) dtb__363)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__364, dtb__365, dtb__366, dtb__367) -> ((((v_usesBinder (fuel - 1)) k) dtb__366) + (((v_usesAlts (fuel - 1)) k) dtb__367))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__368, dtb__369, dtb__370, dtb__371, dtb__372) -> ((((v_usesBinder (fuel - 1)) k) dtb__368) + ((((v_usesAltM (fuel - 1)) k) dtb__370) + ((((v_usesAltM (fuel - 1)) k) dtb__371) + (((v_usesAltM (fuel - 1)) k) dtb__372))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__373) -> (((v_usesList (fuel - 1)) k) dtb__373)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__374, dtb__375, dtb__376, dtb__377, dtb__378) -> (((v_usesBinder (fuel - 1)) k) dtb__378)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__379) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__380) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__381) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__382) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__383) -> 0
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__384) -> 0
  | _ -> failwith "DT: impossible branch"
)))
# 1601 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__385, dtb__386) -> ((((v_usesBinder (fuel - 1)) k) dtb__385) + (((v_usesList (fuel - 1)) k) dtb__386))
  | _ -> failwith "DT: impossible branch"
)))
# 1611 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__387, dtb__388) -> ((((v_usesBinder (fuel - 1)) k) (B_dData_dTuple_dOps.v_secondOf dtb__387)) + (((v_usesFields (fuel - 1)) k) dtb__388))
  | _ -> failwith "DT: impossible branch"
)))
# 1621 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesAlts = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__389, dtb__390) -> ((((v_usesBinder (fuel - 1)) k) (dtb__389).Vuna_dIr_dModel.f_IrAlt_irAltBody) + (((v_usesAlts (fuel - 1)) k) dtb__390))
  | _ -> failwith "DT: impossible branch"
)))
# 1631 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_usesAltM = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__391) -> (((v_usesBinder (fuel - 1)) k) (dtb__391).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 281 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_allForwardable = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__392, dtb__393) -> (let n = (((v_usesBinder (64 + (8 * (Vuna_dIr_dModel.v_irSize mc1)))) dtb__392) mc1) in (if (if (n <= 1) then true else (if (v_isScalarBinder dtb__392) then (n <= 4) else false)) then ((v_allForwardable dtb__393) mc1) else false))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 261 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrapperOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__394) -> (match dtb__394 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__395, dtb__396, dtb__397) -> (let rbs = (v_runtimeBindersOf dtb__395) in (let p = (Vuna_dIr_dAnalysis.v_flattenApp dtb__397) in (match (B_dData_dTuple_dOps.v_firstOf p) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__398) -> (if (if (v_isHandlerCombinator dtb__398) then ((v_allForwardable rbs) dtb__397) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_Wrapper_wrBinders = rbs; f_Wrapper_wrBody = dtb__397 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 297 "app/Vuna/Target/Native/DirectEffect.vuna"
let[@tail_mod_cons] rec v_collectWrappers = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__399, dtb__400) -> (match (v_wrapperOfDef dtb__399) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__401) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__399); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__401 }, (v_collectWrappers dtb__400)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectWrappers dtb__400)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 582 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineWrappers = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then defs else (let ws = (v_collectWrappers defs) in (let p = ((v_inlineDefsOnce ws) defs) in (if (B_dData_dTuple_dOps.v_secondOf p) then ((v_inlineWrappers (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) else defs)))))

# 933 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_betaReduceAll = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__402, dtb__403, dtb__404) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let h = ((v_betaReduceAll (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((v_betaReduceList (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match h with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__405, dtb__406, dtb__407) -> (match ((v_zipBinderArgs (v_runtimeBindersOf dtb__405)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__408) -> (if ((v_allForwardable (v_runtimeBindersOf dtb__405)) dtb__407) then ((v_betaReduceAll (fuel - 1)) (((v_substArgs (64 + (8 * ((Vuna_dIr_dModel.v_irSize dtb__407) + (v_irSizeOfList args))))) dtb__408) dtb__407)) else ((Vuna_dIr_dSynthetic.v_applyAllIr h) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__409, dtb__410, dtb__411, dtb__412) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__409, dtb__410, dtb__411, ((v_betaReduceList (fuel - 1)) dtb__412)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__413, dtb__414, dtb__415, dtb__416) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_betaReduceAll (fuel - 1)) dtb__413), dtb__414, dtb__415, dtb__416))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__417, dtb__418, dtb__419, dtb__420) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_betaReduceAll (fuel - 1)) dtb__417), dtb__418, ((v_betaReduceFields (fuel - 1)) dtb__419), dtb__420))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__421, dtb__422) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__421, ((v_betaReduceList (fuel - 1)) dtb__422)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__423, dtb__424, dtb__425) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__423, dtb__424, ((v_betaReduceAll (fuel - 1)) dtb__425)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__426, dtb__427, dtb__428) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__426, ((v_betaReduceAll (fuel - 1)) dtb__427), ((v_betaReduceAll (fuel - 1)) dtb__428)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__429, dtb__430, dtb__431) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__429, dtb__430, ((v_betaReduceAll (fuel - 1)) dtb__431)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__432) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_betaReduceAll (fuel - 1)) dtb__432)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__433, dtb__434, dtb__435) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_betaReduceAll (fuel - 1)) dtb__433), ((v_betaReduceAll (fuel - 1)) dtb__434), ((v_betaReduceAll (fuel - 1)) dtb__435)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__436, dtb__437, dtb__438, dtb__439) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__436, dtb__437, ((v_betaReduceAll (fuel - 1)) dtb__438), ((v_betaReduceAlts (fuel - 1)) dtb__439)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__440, dtb__441, dtb__442, dtb__443, dtb__444) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_betaReduceAll (fuel - 1)) dtb__440), dtb__441, ((v_betaReduceAltM (fuel - 1)) dtb__442), ((v_betaReduceAltM (fuel - 1)) dtb__443), ((v_betaReduceAltM (fuel - 1)) dtb__444)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__445) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_betaReduceList (fuel - 1)) dtb__445)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__446, dtb__447, dtb__448, dtb__449, dtb__450) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__446, dtb__447, dtb__448, dtb__449, ((v_betaReduceAll (fuel - 1)) dtb__450)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__451) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__452) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__453) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__454) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__455) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__456) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__457) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 972 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__458, dtb__459) -> (Core.C_List__x58__x58_ (((v_betaReduceAll (fuel - 1)) dtb__458), ((v_betaReduceList (fuel - 1)) dtb__459)))
  | _ -> failwith "DT: impossible branch"
)))
# 982 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (let nd_uscrut2 = fs in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__460, dtb__461) -> (match dtb__460 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__462; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__463 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__462; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_betaReduceAll (fuel - 1)) dtb__463) }, ((v_betaReduceFields (fuel - 1)) dtb__461)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 992 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__464, dtb__465) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__464).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__464).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__464).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_betaReduceAlts (fuel - 1)) dtb__465)))
  | _ -> failwith "DT: impossible branch"
)))
# 1002 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__466) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__466).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__466).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__466).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1052 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_kFreeAt = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> ((((v_usesBinder fuel) k) e) = 0))

# 1112 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGo = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__467) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__467) k) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__468) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__469) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__470) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__471) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__472) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__473) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__474, dtb__475, dtb__476) -> ((((v_clauseApp (fuel - 1)) isTail) k) e)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__477, dtb__478, dtb__479) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__478) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__480) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__479) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__481) -> (match ((v_addUses (dtb__480).f_ClauseRewrite_crUses) (dtb__481).f_ClauseRewrite_crUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__482) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__477, (dtb__480).f_ClauseRewrite_crBody, (dtb__481).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__482; f_ClauseRewrite_crNonTail = (if (dtb__480).f_ClauseRewrite_crNonTail then true else (dtb__481).f_ClauseRewrite_crNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__483, dtb__484, dtb__485) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__483) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__486) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__484) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__487) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__485) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__488) -> (match ((v_addUses (dtb__486).f_ClauseRewrite_crUses) ((v_maxUses (dtb__487).f_ClauseRewrite_crUses) (dtb__488).f_ClauseRewrite_crUses)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__489) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrIf ((dtb__486).f_ClauseRewrite_crBody, (dtb__487).f_ClauseRewrite_crBody, (dtb__488).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__489; f_ClauseRewrite_crNonTail = (if (dtb__486).f_ClauseRewrite_crNonTail then true else (if (dtb__487).f_ClauseRewrite_crNonTail then true else (dtb__488).f_ClauseRewrite_crNonTail)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__490, dtb__491, dtb__492, dtb__493) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__492) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__494) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__493) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__495) -> (match ((v_addUses (dtb__494).f_ClauseRewrite_crUses) (dtb__495).f_AltsRewrite_asUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__496) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__490, dtb__491, (dtb__494).f_ClauseRewrite_crBody, (dtb__495).f_AltsRewrite_asItems)); f_ClauseRewrite_crUses = dtb__496; f_ClauseRewrite_crNonTail = (if (dtb__494).f_ClauseRewrite_crNonTail then true else (dtb__495).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__497, dtb__498, dtb__499, dtb__500, dtb__501) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__497) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__502) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__499) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__503) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__500) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__504) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__501) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (match ((v_addUses (dtb__502).f_ClauseRewrite_crUses) ((v_maxUses (dtb__503).f_AltRewrite_atUses) ((v_maxUses (dtb__504).f_AltRewrite_atUses) (dtb__505).f_AltRewrite_atUses))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__506) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrNatCase ((dtb__502).f_ClauseRewrite_crBody, dtb__498, (dtb__503).f_AltRewrite_atAlt, (dtb__504).f_AltRewrite_atAlt, (dtb__505).f_AltRewrite_atAlt)); f_ClauseRewrite_crUses = dtb__506; f_ClauseRewrite_crNonTail = (if (dtb__502).f_ClauseRewrite_crNonTail then true else (if (dtb__503).f_AltRewrite_atNonTail then true else (if (dtb__504).f_AltRewrite_atNonTail then true else (dtb__505).f_AltRewrite_atNonTail))) }))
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
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__507, dtb__508, dtb__509) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__509) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__510) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__507, dtb__508, (dtb__510).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__510).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__510).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__511) -> (match ((((v_clauseGo (fuel - 1)) true) k) dtb__511) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__512) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrTail ((dtb__512).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__512).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__512).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__513, dtb__514, dtb__515, dtb__516) -> (match (((v_clauseList (fuel - 1)) k) dtb__516) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__517) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__513, dtb__514, dtb__515, (dtb__517).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__517).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__517).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__518, dtb__519, dtb__520, dtb__521) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__518) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__522) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrProj ((dtb__522).f_ClauseRewrite_crBody, dtb__519, dtb__520, dtb__521)); f_ClauseRewrite_crUses = (dtb__522).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__522).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__523, dtb__524, dtb__525, dtb__526) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__523) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__527) -> (match (((v_clauseFields (fuel - 1)) k) dtb__525) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (match ((v_addUses (dtb__527).f_ClauseRewrite_crUses) (dtb__528).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__529) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((dtb__527).f_ClauseRewrite_crBody, dtb__524, (dtb__528).f_FieldsRewrite_frItems, dtb__526)); f_ClauseRewrite_crUses = dtb__529; f_ClauseRewrite_crNonTail = (if (dtb__527).f_ClauseRewrite_crNonTail then true else (dtb__528).f_FieldsRewrite_frNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__530) -> (match (((v_clauseList (fuel - 1)) k) dtb__530) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__531) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((dtb__531).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__531).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__531).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__532, dtb__533) -> (match (((v_clauseList (fuel - 1)) k) dtb__533) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__534) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__532, (dtb__534).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__534).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__534).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__535, dtb__536, dtb__537) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__538, dtb__539, dtb__540, dtb__541, dtb__542) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)))
# 1214 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseApp = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (match ((v_resumeArgsOf k) e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__543) -> (let nd_uscrut6 = dtb__543 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__544, dtb__545) -> (match dtb__545 with
  | Core.C_List_Nil -> (if (((v_kFreeAt (fuel - 1)) k) dtb__544) then (let sym = (if isTail then Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume else Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt) in (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (sym)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (k)), (Core.C_List__x58__x58_ (dtb__544, Core.C_List_Nil)))))); f_ClauseRewrite_crUses = 1; f_ClauseRewrite_crNonTail = (Core.v_not isTail) }))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_clauseListApp (fuel - 1)) k) e)
  | _ -> failwith "DT: impossible branch"
))
# 1230 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseListApp = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match ((((v_clauseGo (fuel - 1)) false) k) head) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__546) -> (match (((v_clauseList (fuel - 1)) k) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__547) -> (match ((v_addUses (dtb__546).f_ClauseRewrite_crUses) (dtb__547).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__548) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = ((Vuna_dIr_dSynthetic.v_applyAllIr (dtb__546).f_ClauseRewrite_crBody) (dtb__547).f_ListRewrite_lrItems); f_ClauseRewrite_crUses = dtb__548; f_ClauseRewrite_crNonTail = (if (dtb__546).f_ClauseRewrite_crNonTail then true else (dtb__547).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1249 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = Core.C_List_Nil; f_ListRewrite_lrUses = 0; f_ListRewrite_lrNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__549, dtb__550) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__549) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__551) -> (match (((v_clauseList (fuel - 1)) k) dtb__550) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__552) -> (match ((v_addUses (dtb__551).f_ClauseRewrite_crUses) (dtb__552).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = (Core.C_List__x58__x58_ ((dtb__551).f_ClauseRewrite_crBody, (dtb__552).f_ListRewrite_lrItems)); f_ListRewrite_lrUses = dtb__553; f_ListRewrite_lrNonTail = (if (dtb__551).f_ClauseRewrite_crNonTail then true else (dtb__552).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1268 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__554, dtb__555) -> (match dtb__554 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__556; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__557 } -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__557) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__558) -> (match (((v_clauseFields (fuel - 1)) k) dtb__555) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (match ((v_addUses (dtb__558).f_ClauseRewrite_crUses) (dtb__559).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__560) -> (B_dData_dMaybe.C_Maybe_Just ({ f_FieldsRewrite_frItems = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__556; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__558).f_ClauseRewrite_crBody }, (dtb__559).f_FieldsRewrite_frItems)); f_FieldsRewrite_frUses = dtb__560; f_FieldsRewrite_frNonTail = (if (dtb__558).f_ClauseRewrite_crNonTail then true else (dtb__559).f_FieldsRewrite_frNonTail) }))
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
# 1287 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAlts = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match alts with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = Core.C_List_Nil; f_AltsRewrite_asUses = 0; f_AltsRewrite_asNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__561, dtb__562) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__561).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__563) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__562) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__564) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__561).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__561).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__563).f_ClauseRewrite_crBody }, (dtb__564).f_AltsRewrite_asItems)); f_AltsRewrite_asUses = ((v_maxUses (dtb__563).f_ClauseRewrite_crUses) (dtb__564).f_AltsRewrite_asUses); f_AltsRewrite_asNonTail = (if (dtb__563).f_ClauseRewrite_crNonTail then true else (dtb__564).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1303 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAltM = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = B_dData_dMaybe.C_Maybe_Nothing; f_AltRewrite_atUses = 0; f_AltRewrite_atNonTail = false }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__565) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__565).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__566) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__565).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__565).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__566).f_ClauseRewrite_crBody })); f_AltRewrite_atUses = (dtb__566).f_ClauseRewrite_crUses; f_AltRewrite_atNonTail = (dtb__566).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 824 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_answerGo = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = e in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__567) -> (match (((v_answerGo (fuel - 1)) k) dtb__567) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrTail ((dtb__568).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__568).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__568).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__569, dtb__570, dtb__571) -> (match (((v_answerGo (fuel - 1)) k) dtb__571) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__572) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__569, dtb__570, (dtb__572).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__572).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__572).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__573, dtb__574, dtb__575) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__574) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__576) -> (match (((v_answerGo (fuel - 1)) k) dtb__575) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__577) -> (match ((v_addUses (dtb__576).f_ClauseRewrite_crUses) (dtb__577).f_ClauseRewrite_crUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__573, (dtb__576).f_ClauseRewrite_crBody, (dtb__577).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__578; f_ClauseRewrite_crNonTail = (if (dtb__576).f_ClauseRewrite_crNonTail then true else (dtb__577).f_ClauseRewrite_crNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__579, dtb__580, dtb__581) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__579) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__582) -> (match (((v_answerGo (fuel - 1)) k) dtb__580) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (match (((v_answerGo (fuel - 1)) k) dtb__581) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (match ((v_addUses (dtb__582).f_ClauseRewrite_crUses) ((v_maxUses (dtb__583).f_ClauseRewrite_crUses) (dtb__584).f_ClauseRewrite_crUses)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__585) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrIf ((dtb__582).f_ClauseRewrite_crBody, (dtb__583).f_ClauseRewrite_crBody, (dtb__584).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__585; f_ClauseRewrite_crNonTail = (if (dtb__582).f_ClauseRewrite_crNonTail then true else (if (dtb__583).f_ClauseRewrite_crNonTail then true else (dtb__584).f_ClauseRewrite_crNonTail)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__586, dtb__587, dtb__588, dtb__589, dtb__590) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__586) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (match (((v_answerAltM (fuel - 1)) k) dtb__588) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__592) -> (match (((v_answerAltM (fuel - 1)) k) dtb__589) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__593) -> (match (((v_answerAltM (fuel - 1)) k) dtb__590) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__594) -> (match ((v_addUses (dtb__591).f_ClauseRewrite_crUses) ((v_maxUses (dtb__592).f_AltRewrite_atUses) ((v_maxUses (dtb__593).f_AltRewrite_atUses) (dtb__594).f_AltRewrite_atUses))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__595) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrNatCase ((dtb__591).f_ClauseRewrite_crBody, dtb__587, (dtb__592).f_AltRewrite_atAlt, (dtb__593).f_AltRewrite_atAlt, (dtb__594).f_AltRewrite_atAlt)); f_ClauseRewrite_crUses = dtb__595; f_ClauseRewrite_crNonTail = (if (dtb__591).f_ClauseRewrite_crNonTail then true else (if (dtb__592).f_AltRewrite_atNonTail then true else (if (dtb__593).f_AltRewrite_atNonTail then true else (dtb__594).f_AltRewrite_atNonTail))) }))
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
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__596, dtb__597, dtb__598, dtb__599) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__598) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__600) -> (match (((v_answerAlts (fuel - 1)) k) dtb__599) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> (match ((v_addUses (dtb__600).f_ClauseRewrite_crUses) (dtb__601).f_AltsRewrite_asUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__596, dtb__597, (dtb__600).f_ClauseRewrite_crBody, (dtb__601).f_AltsRewrite_asItems)); f_ClauseRewrite_crUses = dtb__602; f_ClauseRewrite_crNonTail = (if (dtb__600).f_ClauseRewrite_crNonTail then true else (dtb__601).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__603, dtb__604, dtb__605, dtb__606) -> (match dtb__606 with
  | Core.C_List__x58__x58_ (dtb__607, dtb__608) -> (match dtb__607 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__609, dtb__610, dtb__611) -> (match dtb__608 with
  | Core.C_List_Nil -> (if (if (dtb__603 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__604 = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (let nd_uscrut15 = (v_runtimeBindersOf dtb__609) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__612, dtb__613) -> (match dtb__613 with
  | Core.C_List_Nil -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__611) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__614) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__603, dtb__604, dtb__605, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__609, dtb__610, (dtb__614).f_ClauseRewrite_crBody)), Core.C_List_Nil)))); f_ClauseRewrite_crUses = (dtb__614).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__614).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)) else ((((v_clauseGo (fuel - 1)) false) k) e))
  | _ -> ((((v_clauseGo (fuel - 1)) false) k) e)
)
  | _ -> ((((v_clauseGo (fuel - 1)) false) k) e)
)
  | _ -> ((((v_clauseGo (fuel - 1)) false) k) e)
)
  | _ -> ((((v_clauseGo (fuel - 1)) false) k) e)
))))
# 903 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_answerAlts = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match alts with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = Core.C_List_Nil; f_AltsRewrite_asUses = 0; f_AltsRewrite_asNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__615, dtb__616) -> (match (((v_answerGo (fuel - 1)) k) (dtb__615).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__617) -> (match (((v_answerAlts (fuel - 1)) k) dtb__616) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__615).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__615).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__617).f_ClauseRewrite_crBody }, (dtb__618).f_AltsRewrite_asItems)); f_AltsRewrite_asUses = ((v_maxUses (dtb__617).f_ClauseRewrite_crUses) (dtb__618).f_AltsRewrite_asUses); f_AltsRewrite_asNonTail = (if (dtb__617).f_ClauseRewrite_crNonTail then true else (dtb__618).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 919 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_answerAltM = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = B_dData_dMaybe.C_Maybe_Nothing; f_AltRewrite_atUses = 0; f_AltRewrite_atNonTail = false }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (match (((v_answerGo (fuel - 1)) k) (dtb__619).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__619).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__619).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__620).f_ClauseRewrite_crBody })); f_AltRewrite_atUses = (dtb__620).f_ClauseRewrite_crUses; f_AltRewrite_atNonTail = (dtb__620).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 809 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_transformAnswerClause = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_IrBinder) (body : Vuna_dIr_dModel.t_Ir) -> (let body1 = ((v_betaReduceAll (64 + (8 * (Vuna_dIr_dModel.v_irSize body)))) body) in (match (((v_answerGo (64 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) k) body1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__621) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (dtb__621).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = true }))
  | _ -> failwith "DT: impossible branch"
)))

# 787 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_transformClause = (fun (isAns : bool) (opH0 : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH0) with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__622, dtb__623, dtb__624) -> (let nd_uscrut5 = (v_runtimeBindersOf dtb__622) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__625, dtb__626) -> (match dtb__626 with
  | Core.C_List__x58__x58_ (dtb__627, dtb__628) -> (match dtb__628 with
  | Core.C_List_Nil -> (if (Core.v_not (v_isFunBinder dtb__627)) then B_dData_dMaybe.C_Maybe_Nothing else (if (if isAns then true else (v_isAnswerTy dtb__623)) then ((((v_transformAnswerClause dtb__622) dtb__623) dtb__627) dtb__624) else (match ((((v_clauseGo (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__624)))) true) dtb__627) dtb__624) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__629) -> (if ((dtb__629).f_ClauseRewrite_crUses = 0) then (if (v_isAbortResult dtb__623) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__622, dtb__623, (dtb__629).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (if (dtb__629).f_ClauseRewrite_crNonTail then (if (v_isAbortResult dtb__623) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__622, dtb__623, (dtb__629).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__622, dtb__623, (dtb__629).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false }))))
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
  | Core.C_List__x58__x58_ (dtb__630, dtb__631) -> (match ((v_findDefByName dtb__630) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__631) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__632) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__632) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__631) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__633) -> (match ((v_transformClause (v_defIsAnswer dtb__632)) dtb__633) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__631) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__634) -> (let name = ((v_cloneNameOf dtb__630) mc1) in (let clone = (Vuna_dIr_dModel.C_IrDef_IrDef (name, (Vuna_dIr_dModel.v_irDefArity dtb__632), (Vuna_dIr_dModel.v_irDefDeps dtb__632), (Vuna_dIr_dModel.v_irDefTy dtb__632), (dtb__634).f_ClauseInfo_ciBody, (Vuna_dIr_dModel.v_irDefRecValueOk dtb__632), (Vuna_dIr_dModel.v_irDefInitGuard dtb__632), (Vuna_dIr_dModel.v_irDefSpan dtb__632))) in ((((v_collectClauseClonesGo dtb__631) (Core.C_List__x58__x58_ (name, mc1))) mc2) (Core.C_List__x58__x58_ ({ f_ClauseClone_ccFrom = dtb__630; f_ClauseClone_ccDef = clone; f_ClauseClone_ccAnswer = (dtb__634).f_ClauseInfo_ciAnswer }, mc3)))))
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
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__635) -> (match ((v_lookupClone clones) dtb__635) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__636) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrGlobal ((Vuna_dIr_dModel.v_irDefName (v_cloneDefOf dtb__636)))); f_ClauseInfo_ciAnswer = (v_cloneAnswerOf dtb__636) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_transformClause false) opH0)
))

# 663 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_expandHandlerCall = (fun (clones : t_ClauseClone Core.t_List) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (next : int) -> (if (Core.v_not (v_isExpandableCombinator name)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((B_dData_dList.v_length args) <> 7) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_nthIr (v_opHIndex name)) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__637) -> (match ((v_expandOpH clones) dtb__637) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__638) -> (match ((v_argIdsOf name) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__639) -> (B_dData_dMaybe.C_Maybe_Just ((((((((v_buildHandleFor (dtb__638).f_ClauseInfo_ciAnswer) (dtb__639).f_HandlerArgs_haKeyId) (dtb__639).f_HandlerArgs_haNameId) (dtb__639).f_HandlerArgs_haRet) (dtb__638).f_ClauseInfo_ciBody) (dtb__639).f_HandlerArgs_haComp) next)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1339 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteExpr = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = e in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__640) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__641) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__642) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__643) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__644) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__645) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__646) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__647, dtb__648) -> (match dtb__647 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__649) -> (match dtb__649 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__648) with
  | dtb__650 -> (let nd_uscrut9 = (B_dData_dTuple_dOps.v_firstOf dtb__650) in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__651, dtb__652) -> (match dtb__652 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__651, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__650) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__650))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__650) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__650))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__650) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__648) with
  | dtb__653 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__647, (B_dData_dTuple_dOps.v_firstOf dtb__653))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__653) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__648) with
  | dtb__654 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__647, (B_dData_dTuple_dOps.v_firstOf dtb__654))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__654) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__655, dtb__656, dtb__657, dtb__658, dtb__659) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__659) with
  | dtb__660 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__655, dtb__656, dtb__657, dtb__658, (B_dData_dTuple_dOps.v_firstOf dtb__660))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__660) }
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__661) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__661) with
  | dtb__662 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf dtb__662))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__662) }
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__663, dtb__664, dtb__665, dtb__666, dtb__667) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__663) with
  | dtb__668 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__668)) dtb__665) with
  | dtb__669 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__669)) dtb__666) with
  | dtb__670 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__670)) dtb__667) with
  | dtb__671 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf dtb__668), dtb__664, (B_dData_dTuple_dOps.v_firstOf dtb__669), (B_dData_dTuple_dOps.v_firstOf dtb__670), (B_dData_dTuple_dOps.v_firstOf dtb__671))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__671) }
)
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__672, dtb__673, dtb__674, dtb__675) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__674) with
  | dtb__676 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__676)) dtb__675) with
  | dtb__677 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__672, dtb__673, (B_dData_dTuple_dOps.v_firstOf dtb__676), (B_dData_dTuple_dOps.v_firstOf dtb__677))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__677) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__678, dtb__679, dtb__680) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__678) with
  | dtb__681 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__681)) dtb__679) with
  | dtb__682 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__682)) dtb__680) with
  | dtb__683 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf dtb__681), (B_dData_dTuple_dOps.v_firstOf dtb__682), (B_dData_dTuple_dOps.v_firstOf dtb__683))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__683) }
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__684) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__684) with
  | dtb__685 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf dtb__685))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__685) }
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__686, dtb__687, dtb__688) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__688) with
  | dtb__689 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__686, dtb__687, (B_dData_dTuple_dOps.v_firstOf dtb__689))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__689) }
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__690, dtb__691, dtb__692) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__691) with
  | dtb__693 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__693)) dtb__692) with
  | dtb__694 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__690, (B_dData_dTuple_dOps.v_firstOf dtb__693), (B_dData_dTuple_dOps.v_firstOf dtb__694))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__694) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__695, dtb__696, dtb__697) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__697) with
  | dtb__698 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__695, dtb__696, (B_dData_dTuple_dOps.v_firstOf dtb__698))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__698) }
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__699, dtb__700, dtb__701, dtb__702) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__699) with
  | dtb__703 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__703)) dtb__701) with
  | dtb__704 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf dtb__703), dtb__700, (B_dData_dTuple_dOps.v_firstOf dtb__704), dtb__702)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__704) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__705, dtb__706, dtb__707, dtb__708) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__705) with
  | dtb__709 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf dtb__709), dtb__706, dtb__707, dtb__708)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__709) }
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__710, dtb__711, dtb__712, dtb__713) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__713) with
  | dtb__714 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__710, dtb__711, dtb__712, (B_dData_dTuple_dOps.v_firstOf dtb__714))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__714) }
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__715, dtb__716, dtb__717) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args0 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut11 = head in (match nd_uscrut11 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__718) -> (match dtb__718 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__719) -> (match dtb__719 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__720 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__720) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__721, dtb__722) -> (match dtb__722 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__721, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__720) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__720)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__720) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__720)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__720) }
))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__723 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__723) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__724, dtb__725) -> (match dtb__725 with
  | Core.C_List__x58__x58_ (dtb__726, dtb__727) -> (match dtb__727 with
  | Core.C_List__x58__x58_ (dtb__728, dtb__729) -> (match dtb__729 with
  | Core.C_List__x58__x58_ (dtb__730, dtb__731) -> (match dtb__731 with
  | Core.C_List__x58__x58_ (dtb__732, dtb__733) -> (match dtb__733 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform)), (Core.C_List__x58__x58_ (dtb__728, (Core.C_List__x58__x58_ (dtb__730, (Core.C_List__x58__x58_ (dtb__732, Core.C_List_Nil)))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__723)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__734 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__734)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__734) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__735 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__735)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__735) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__736) -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__737 -> (match ((((v_expandHandlerCall clones) dtb__736) (B_dData_dTuple_dOps.v_firstOf dtb__737)) (B_dData_dTuple_dOps.v_secondOf dtb__737)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__738) -> dtb__738
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__736))) (B_dData_dTuple_dOps.v_firstOf dtb__737)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__737) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) head) with
  | dtb__739 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__739)) args0) with
  | dtb__740 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf dtb__739)) (B_dData_dTuple_dOps.v_firstOf dtb__740)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__740) }
)
)
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 1449 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteList = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = xs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__741, dtb__742) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__741) with
  | dtb__743 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__743)) dtb__742) with
  | dtb__744 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf dtb__743), (B_dData_dTuple_dOps.v_firstOf dtb__744))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__744) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1463 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteFields = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = fs in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__745, dtb__746) -> (match dtb__745 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__747; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__748 } -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__748) with
  | dtb__749 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__749)) dtb__746) with
  | dtb__750 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__747; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf dtb__749) }, (B_dData_dTuple_dOps.v_firstOf dtb__750))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__750) }
)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | _ -> failwith "DT: impossible branch"
))))
# 1477 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAlts = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match alts with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__751, dtb__752) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__751).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__753 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__753)) dtb__752) with
  | dtb__754 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__751).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__751).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__753) }, (B_dData_dTuple_dOps.v_firstOf dtb__754))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__754) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1491 "app/Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAltM = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | B_dData_dMaybe.C_Maybe_Just (dtb__755) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__755).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__756 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__755).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__755).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__756) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__756) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 1332 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDef = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__757, dtb__758, dtb__759, dtb__760, dtb__761, dtb__762, dtb__763, dtb__764) -> (let p = ((((v_rewriteExpr mc0) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__761)))) mc1) dtb__761) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__757, dtb__758, dtb__759, dtb__760, (B_dData_dTuple_dOps.v_firstOf p), dtb__762, dtb__763, dtb__764)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))

# 1323 "app/Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteDefsGo = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__765, dtb__766) -> (let p = (((v_rewriteDef mc0) mc1) dtb__765) in (let q = (((v_rewriteDefsGo mc0) (B_dData_dTuple_dOps.v_secondOf p)) dtb__766) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1319 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDefs = (fun (clones : t_ClauseClone Core.t_List) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dTuple_dOps.v_firstOf (((v_rewriteDefsGo clones) 0) ds)))

# 597 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lowerFromSeeds = (fun (seeds : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let inlined = ((v_inlineWrappers 16) defs) in (let clonePairs = (v_collectClauseClones inlined) in (let rewritten = ((v_rewriteDefs clonePairs) inlined) in (let withClones = ((B_dData_dList.v_append rewritten) ((B_dData_dList.v_map v_cloneDefOf) clonePairs)) in (let reach1 = ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds) withClones) in (if (v_anyDefResidual reach1) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (reach1)))))))))

# 171 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccFrom = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__767; f_ClauseClone_ccDef = dtb__768; f_ClauseClone_ccAnswer = dtb__769 } -> dtb__767
  | _ -> failwith "DT: impossible branch"
))

# 172 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccDef = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__770; f_ClauseClone_ccDef = dtb__771; f_ClauseClone_ccAnswer = dtb__772 } -> dtb__771
  | _ -> failwith "DT: impossible branch"
))

# 173 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ccAnswer = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__773; f_ClauseClone_ccDef = dtb__774; f_ClauseClone_ccAnswer = dtb__775 } -> dtb__775
  | _ -> failwith "DT: impossible branch"
))

# 256 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrBinders = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__776; f_Wrapper_wrBody = dtb__777 } -> dtb__776
  | _ -> failwith "DT: impossible branch"
))

# 257 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_wrBody = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__778; f_Wrapper_wrBody = dtb__779 } -> dtb__779
  | _ -> failwith "DT: impossible branch"
))

# 685 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haKeyId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__780; f_HandlerArgs_haNameId = dtb__781; f_HandlerArgs_haRet = dtb__782; f_HandlerArgs_haComp = dtb__783 } -> dtb__780
  | _ -> failwith "DT: impossible branch"
))

# 686 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haNameId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__784; f_HandlerArgs_haNameId = dtb__785; f_HandlerArgs_haRet = dtb__786; f_HandlerArgs_haComp = dtb__787 } -> dtb__785
  | _ -> failwith "DT: impossible branch"
))

# 687 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haRet = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__788; f_HandlerArgs_haNameId = dtb__789; f_HandlerArgs_haRet = dtb__790; f_HandlerArgs_haComp = dtb__791 } -> dtb__790
  | _ -> failwith "DT: impossible branch"
))

# 688 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_haComp = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__792; f_HandlerArgs_haNameId = dtb__793; f_HandlerArgs_haRet = dtb__794; f_HandlerArgs_haComp = dtb__795 } -> dtb__795
  | _ -> failwith "DT: impossible branch"
))

# 758 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ciBody = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__796; f_ClauseInfo_ciAnswer = dtb__797 } -> dtb__796
  | _ -> failwith "DT: impossible branch"
))

# 759 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_ciAnswer = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__798; f_ClauseInfo_ciAnswer = dtb__799 } -> dtb__799
  | _ -> failwith "DT: impossible branch"
))

# 1056 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crBody = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__800; f_ClauseRewrite_crUses = dtb__801; f_ClauseRewrite_crNonTail = dtb__802 } -> dtb__800
  | _ -> failwith "DT: impossible branch"
))

# 1057 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crUses = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__803; f_ClauseRewrite_crUses = dtb__804; f_ClauseRewrite_crNonTail = dtb__805 } -> dtb__804
  | _ -> failwith "DT: impossible branch"
))

# 1058 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_crNonTail = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__806; f_ClauseRewrite_crUses = dtb__807; f_ClauseRewrite_crNonTail = dtb__808 } -> dtb__808
  | _ -> failwith "DT: impossible branch"
))

# 1062 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrItems = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__809; f_ListRewrite_lrUses = dtb__810; f_ListRewrite_lrNonTail = dtb__811 } -> dtb__809
  | _ -> failwith "DT: impossible branch"
))

# 1063 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrUses = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__812; f_ListRewrite_lrUses = dtb__813; f_ListRewrite_lrNonTail = dtb__814 } -> dtb__813
  | _ -> failwith "DT: impossible branch"
))

# 1064 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_lrNonTail = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__815; f_ListRewrite_lrUses = dtb__816; f_ListRewrite_lrNonTail = dtb__817 } -> dtb__817
  | _ -> failwith "DT: impossible branch"
))

# 1068 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frItems = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__818; f_FieldsRewrite_frUses = dtb__819; f_FieldsRewrite_frNonTail = dtb__820 } -> dtb__818
  | _ -> failwith "DT: impossible branch"
))

# 1069 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frUses = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__821; f_FieldsRewrite_frUses = dtb__822; f_FieldsRewrite_frNonTail = dtb__823 } -> dtb__822
  | _ -> failwith "DT: impossible branch"
))

# 1070 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_frNonTail = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__824; f_FieldsRewrite_frUses = dtb__825; f_FieldsRewrite_frNonTail = dtb__826 } -> dtb__826
  | _ -> failwith "DT: impossible branch"
))

# 1074 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asItems = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__827; f_AltsRewrite_asUses = dtb__828; f_AltsRewrite_asNonTail = dtb__829 } -> dtb__827
  | _ -> failwith "DT: impossible branch"
))

# 1075 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asUses = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__830; f_AltsRewrite_asUses = dtb__831; f_AltsRewrite_asNonTail = dtb__832 } -> dtb__831
  | _ -> failwith "DT: impossible branch"
))

# 1076 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_asNonTail = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__833; f_AltsRewrite_asUses = dtb__834; f_AltsRewrite_asNonTail = dtb__835 } -> dtb__835
  | _ -> failwith "DT: impossible branch"
))

# 1080 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atAlt = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__836; f_AltRewrite_atUses = dtb__837; f_AltRewrite_atNonTail = dtb__838 } -> dtb__836
  | _ -> failwith "DT: impossible branch"
))

# 1081 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atUses = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__839; f_AltRewrite_atUses = dtb__840; f_AltRewrite_atNonTail = dtb__841 } -> dtb__840
  | _ -> failwith "DT: impossible branch"
))

# 1082 "app/Vuna/Target/Native/DirectEffect.vuna"
let v_atNonTail = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__842; f_AltRewrite_atUses = dtb__843; f_AltRewrite_atNonTail = dtb__844 } -> dtb__844
  | _ -> failwith "DT: impossible branch"
))

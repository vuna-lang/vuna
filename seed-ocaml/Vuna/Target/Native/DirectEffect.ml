open Vuna_runtime
type t_ClauseClone = { f_ClauseClone_ccFrom : string; f_ClauseClone_ccDef : Vuna_dIr_dModel.t_IrDef; f_ClauseClone_ccAnswer : bool; f_ClauseClone_ccInline : bool }
and t_Wrapper = { f_Wrapper_wrBinders : Vuna_dIr_dModel.t_IrBinder Core.t_List; f_Wrapper_wrBody : Vuna_dIr_dModel.t_Ir }
and t_HandlerArgs = { f_HandlerArgs_haKeyId : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haNameId : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haRet : Vuna_dIr_dModel.t_Ir; f_HandlerArgs_haComp : Vuna_dIr_dModel.t_Ir }
and t_ClauseInfo = { f_ClauseInfo_ciBody : Vuna_dIr_dModel.t_Ir; f_ClauseInfo_ciAnswer : bool; f_ClauseInfo_ciInline : bool }
and t_ClauseRewrite = { f_ClauseRewrite_crBody : Vuna_dIr_dModel.t_Ir; f_ClauseRewrite_crUses : int; f_ClauseRewrite_crNonTail : bool }
and t_ListRewrite = { f_ListRewrite_lrItems : Vuna_dIr_dModel.t_Ir Core.t_List; f_ListRewrite_lrUses : int; f_ListRewrite_lrNonTail : bool }
and t_FieldsRewrite = { f_FieldsRewrite_frItems : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List; f_FieldsRewrite_frUses : int; f_FieldsRewrite_frNonTail : bool }
and t_AltsRewrite = { f_AltsRewrite_asItems : Vuna_dIr_dModel.t_IrAlt Core.t_List; f_AltsRewrite_asUses : int; f_AltsRewrite_asNonTail : bool }
and t_AltRewrite = { f_AltRewrite_atAlt : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe; f_AltRewrite_atUses : int; f_AltRewrite_atNonTail : bool }

# 30 "Vuna/Target/Native/DirectEffect.vuna"
let v_directEffectIdBase = 400000000000000000

# 34 "Vuna/Target/Native/DirectEffect.vuna"
let v_freshBinderAt = (fun (n : int) (name : string) -> { Vuna_dIr_dModel.f_IrBinder_irBinderId = (0 - (v_directEffectIdBase + n)); Vuna_dIr_dModel.f_IrBinder_irBinderName = (Vuna_dIr_dModel.C_IrBName_IrBUser (name)); Vuna_dIr_dModel.f_IrBinder_irBinderErased = false; Vuna_dIr_dModel.f_IrBinder_irBinderTy = (B_dData_dMaybe.C_Maybe_Just (Vuna_dIr_dModel.C_IrTy_IrTyOpaque)) })

# 50 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_cloneNameBump = (fun (g : string) (used : string Core.t_List) (fuel : int) -> (if (fuel <= 0) then (String.concat "" [g; "@dclause"; (string_of_int 1000)]) else (let cand = (String.concat "" [g; "@dclause"; (string_of_int fuel)]) in (if ((B_dData_dList.v_memName cand) used) then (((v_cloneNameBump g) used) (fuel - 1)) else cand))))

# 42 "Vuna/Target/Native/DirectEffect.vuna"
let v_cloneNameOf = (fun (g : string) (used : string Core.t_List) -> (let base = (g ^ "@dclause") in (if ((B_dData_dList.v_memName base) used) then (((v_cloneNameBump g) used) 1000) else base)))

# 61 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_findDefByName = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__0, dtb__1) -> (if ((Vuna_dIr_dModel.v_irDefName dtb__0) = mc0) then (B_dData_dMaybe.C_Maybe_Just (dtb__0)) else ((v_findDefByName mc0) dtb__1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 178 "Vuna/Target/Native/DirectEffect.vuna"
let v_cloneFromOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccFrom)

# 182 "Vuna/Target/Native/DirectEffect.vuna"
let v_cloneDefOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccDef)

# 186 "Vuna/Target/Native/DirectEffect.vuna"
let v_cloneAnswerOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccAnswer)

# 190 "Vuna/Target/Native/DirectEffect.vuna"
let v_cloneInlineOf = (fun (c : t_ClauseClone) -> (c).f_ClauseClone_ccInline)

# 234 "Vuna/Target/Native/DirectEffect.vuna"
let[@tail_mod_cons] rec v_dedupeNames = (fun (mc0 : string Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__2, dtb__3) -> (if ((B_dData_dList.v_memName dtb__2) dtb__3) then (v_dedupeNames dtb__3) else (Core.C_List__x58__x58_ (dtb__2, (v_dedupeNames dtb__3))))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 239 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupClone = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__4, dtb__5) -> (if ((v_cloneFromOf dtb__4) = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__4)) else ((v_lookupClone dtb__5) mc1))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 296 "Vuna/Target/Native/DirectEffect.vuna"
let v_isScalarBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__6) -> (match dtb__6 with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | _ -> false
)
  | _ -> false
)))

# 312 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupWrapper = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : string) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (match dtb__7 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__9; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__10 } -> (if (dtb__9 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__10)) else ((v_lookupWrapper dtb__8) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 317 "Vuna/Target/Native/DirectEffect.vuna"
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

# 327 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_lookupArg = (fun (mc0 : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : int) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__18, dtb__19) -> (match dtb__18 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__20; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__21 } -> (if (dtb__20 = mc1) then (B_dData_dMaybe.C_Maybe_Just (dtb__21)) else ((v_lookupArg dtb__19) mc1))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 332 "Vuna/Target/Native/DirectEffect.vuna"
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
# 364 "Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsList = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__75, dtb__76) -> (Core.C_List__x58__x58_ ((((v_substArgs (fuel - 1)) env) dtb__75), (((v_substArgsList (fuel - 1)) env) dtb__76)))
  | _ -> failwith "DT: impossible branch"
)))
# 374 "Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsFields = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__77, dtb__78) -> (match dtb__77 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__80 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__79; B_dData_dTuple.f_Tuple2_t2_u1 = (((v_substArgs (fuel - 1)) env) dtb__80) }, (((v_substArgsFields (fuel - 1)) env) dtb__78)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 384 "Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsAlts = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__81, dtb__82) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substArgs (fuel - 1)) env) (dtb__81).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, (((v_substArgsAlts (fuel - 1)) env) dtb__82)))
  | _ -> failwith "DT: impossible branch"
)))
# 394 "Vuna/Target/Native/DirectEffect.vuna"
and v_substArgsAltM = (fun (fuel : int) (env : (int, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__83) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (((v_substArgs (fuel - 1)) env) (dtb__83).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 564 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_irSizeOfList = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__84, dtb__85) -> ((Vuna_dIr_dModel.v_irSize dtb__84) + (v_irSizeOfList dtb__85))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 404 "Vuna/Target/Native/DirectEffect.vuna"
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
# 425 "Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAppKids = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (head : Vuna_dIr_dModel.t_Ir) (args : Vuna_dIr_dModel.t_Ir Core.t_List) -> (let h = (((v_inlineWrappersIn ws) (fuel - 1)) head) in (let q = (((v_inlineListIn ws) (fuel - 1)) args) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf h)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf h) then true else (B_dData_dTuple_dOps.v_secondOf q)) })))
# 433 "Vuna/Target/Native/DirectEffect.vuna"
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
# 509 "Vuna/Target/Native/DirectEffect.vuna"
and v_inlineListIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = xs; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Core.C_List__x58__x58_ (dtb__141, dtb__142) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__141) in (let r = (((v_inlineListIn ws) (fuel - 1)) dtb__142) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf q), (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)))
# 523 "Vuna/Target/Native/DirectEffect.vuna"
and v_inlineFieldsIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__143, dtb__144) -> (match dtb__143 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__146 } -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) dtb__146) in (let r = (((v_inlineFieldsIn ws) (fuel - 1)) dtb__144) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__145; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf q) }, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))))
# 537 "Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAltsIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match alts with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | Core.C_List__x58__x58_ (dtb__147, dtb__148) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltBody) in (let r = (((v_inlineAltsIn ws) (fuel - 1)) dtb__148) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__147).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf q) }, (B_dData_dTuple_dOps.v_firstOf r))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf q) then true else (B_dData_dTuple_dOps.v_secondOf r)) }))
  | _ -> failwith "DT: impossible branch"
)))
# 551 "Vuna/Target/Native/DirectEffect.vuna"
and v_inlineAltMIn = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = false } else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | B_dData_dMaybe.C_Maybe_Just (dtb__149) -> (let q = (((v_inlineWrappersIn ws) (fuel - 1)) (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltBody) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__149).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf q) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | _ -> failwith "DT: impossible branch"
)))

# 582 "Vuna/Target/Native/DirectEffect.vuna"
let v_inlineDefOnce = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef) -> (match mc1 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__150, dtb__151, dtb__152, dtb__153, dtb__154, dtb__155, dtb__156, dtb__157) -> (let q = (((v_inlineWrappersIn mc0) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__154)))) dtb__154) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__150, dtb__151, dtb__152, dtb__153, (B_dData_dTuple_dOps.v_firstOf q), dtb__155, dtb__156, dtb__157)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) })
  | _ -> failwith "DT: impossible branch"
))

# 573 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineDefsOnceGo = (fun (mc0 : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (let p = ((v_inlineDefOnce mc0) dtb__158) in (let q = (((v_inlineDefsOnceGo mc0) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), mc1))) dtb__159) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf q); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc1); B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 569 "Vuna/Target/Native/DirectEffect.vuna"
let v_inlineDefsOnce = (fun (ws : (string, t_Wrapper) B_dData_dTuple.t_Tuple2 Core.t_List) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (((v_inlineDefsOnceGo ws) Core.C_List_Nil) ds))

# 619 "Vuna/Target/Native/DirectEffect.vuna"
let v_coreHandlerNames = (Core.C_List__x58__x58_ ("Core.handleCore", (Core.C_List__x58__x58_ ("Core.handleCoreAt", (Core.C_List__x58__x58_ ("Core.handleCoreLin", (Core.C_List__x58__x58_ ("Core.handleWith", (Core.C_List__x58__x58_ ("Core.handleWithAt", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCore", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreAt", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreLin", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWith", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithAt", Core.C_List_Nil))))))))))))))))))))

# 635 "Vuna/Target/Native/DirectEffect.vuna"
let v_coreHandlerIdNames = (Core.C_List__x58__x58_ ("Core.handleCoreId", (Core.C_List__x58__x58_ ("Core.handleCoreAtId", (Core.C_List__x58__x58_ ("Core.handleCoreLinId", (Core.C_List__x58__x58_ ("Core.handleWithId", (Core.C_List__x58__x58_ ("Core.handleWithAtId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreAtId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleCoreLinId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithId", (Core.C_List__x58__x58_ ("Base.Effect.Core.handleWithAtId", Core.C_List_Nil))))))))))))))))))))

# 652 "Vuna/Target/Native/DirectEffect.vuna"
let v_isHandlerCombinator = (fun (n : string) -> (if ((B_dData_dList.v_memName n) v_coreHandlerNames) then true else ((B_dData_dList.v_memName n) v_coreHandlerIdNames)))

# 656 "Vuna/Target/Native/DirectEffect.vuna"
let v_isExpandableCombinator = (fun (n : string) -> ((B_dData_dList.v_memName n) v_coreHandlerIdNames))

# 660 "Vuna/Target/Native/DirectEffect.vuna"
let v_isWithHandler = (fun (n : string) -> (if (if (if (n = "Core.handleWithId") then true else (n = "Base.Effect.Core.handleWithId")) then true else (n = "Core.handleWithAtId")) then true else (n = "Base.Effect.Core.handleWithAtId")))

# 688 "Vuna/Target/Native/DirectEffect.vuna"
let v_opHIndex = (fun (name : string) -> (if (v_isWithHandler name) then 6 else 5))

# 711 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_nthIr = (fun (i : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (i < 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if (i = 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__160)) else ((v_nthIr (i - 1)) dtb__161))
  | _ -> failwith "DT: impossible branch"
)))

# 699 "Vuna/Target/Native/DirectEffect.vuna"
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

# 730 "Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandle = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let u = ((v_freshBinderAt next) ("__dHandleU" ^ (string_of_int next))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dHandleF" ^ (string_of_int fN))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandle)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let body = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, body)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 2) }))))))

# 746 "Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleInline = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let u = ((v_freshBinderAt next) ("__dInlineU" ^ (string_of_int next))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dInlineF" ^ (string_of_int fN))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleInline)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let body = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, body)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 2) }))))))

# 762 "Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleAnswer = (fun (keyId : Vuna_dIr_dModel.t_Ir) (nameId : Vuna_dIr_dModel.t_Ir) (ret : Vuna_dIr_dModel.t_Ir) (opH : Vuna_dIr_dModel.t_Ir) (comp : Vuna_dIr_dModel.t_Ir) (next : int) -> (let uN = next in (let u = ((v_freshBinderAt uN) ("__dAnsU" ^ (string_of_int uN))) in (let fN = (next + 1) in (let f = ((v_freshBinderAt fN) ("__dAnsF" ^ (string_of_int fN))) in (let u2N = (next + 2) in (let u2 = ((v_freshBinderAt u2N) ("__dAnsU2" ^ (string_of_int u2N))) in (let alt = { Vuna_dIr_dModel.f_IrAlt_irAltCtor = (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = Vuna_dIr_dModel.v_irEffTypeName; B_dData_dTuple.f_Tuple2_t2_u1 = Vuna_dIr_dModel.v_irEffMkCtor })); Vuna_dIr_dModel.f_IrAlt_irAltBinders = (Core.C_List__x58__x58_ (f, Core.C_List_Nil)); Vuna_dIr_dModel.f_IrAlt_irAltBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDHandleA)), (Core.C_List__x58__x58_ (keyId, (Core.C_List__x58__x58_ (nameId, (Core.C_List__x58__x58_ (ret, (Core.C_List__x58__x58_ (opH, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (f)), Core.C_List_Nil)))))))))))) } in (let innerBody = (Vuna_dIr_dModel.C_Ir_IrCase ((B_dData_dMaybe.C_Maybe_Just ((Vuna_dIr_dModel.C_IrTy_IrTyData (Vuna_dIr_dModel.v_irEffTypeName, Core.C_List_Nil)))), B_dData_dMaybe.C_Maybe_Nothing, comp, (Core.C_List__x58__x58_ (alt, Core.C_List_Nil)))) in (let inner = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u2, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, innerBody)), Core.C_List_Nil)))) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (Vuna_dIr_dModel.v_irEffTypeName, Vuna_dIr_dModel.v_irEffMkCtor, B_dData_dMaybe.C_Maybe_Nothing, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam ((Core.C_List__x58__x58_ (u, Core.C_List_Nil)), B_dData_dMaybe.C_Maybe_Nothing, inner)), Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (next + 3) }))))))))))

# 721 "Vuna/Target/Native/DirectEffect.vuna"
let v_buildHandleFor = (fun (mc0 : bool) (mc1 : bool) (mc2 : Vuna_dIr_dModel.t_Ir) (mc3 : Vuna_dIr_dModel.t_Ir) (mc4 : Vuna_dIr_dModel.t_Ir) (mc5 : Vuna_dIr_dModel.t_Ir) (mc6 : Vuna_dIr_dModel.t_Ir) (mc7 : int) -> (if mc0 then ((((((v_buildHandleAnswer mc2) mc3) mc4) mc5) mc6) mc7) else (if mc1 then ((((((v_buildHandleInline mc2) mc3) mc4) mc5) mc6) mc7) else ((((((v_buildHandle mc2) mc3) mc4) mc5) mc6) mc7))))

# 790 "Vuna/Target/Native/DirectEffect.vuna"
let v_isAnswerTy = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__178) -> (match dtb__178 with
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__179, dtb__180) -> (dtb__179 = Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 800 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_peelFun = (fun (mc0 : Vuna_dIr_dModel.t_IrTy) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__181, dtb__182) -> (v_peelFun dtb__182)
  | _ -> mc0
))

# 795 "Vuna/Target/Native/DirectEffect.vuna"
let v_resultTyOf = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__183) -> (B_dData_dMaybe.C_Maybe_Just ((v_peelFun dtb__183)))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 806 "Vuna/Target/Native/DirectEffect.vuna"
let v_defIsAnswer = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (v_isAnswerTy (v_resultTyOf (Vuna_dIr_dModel.v_irDefTy d))))

# 832 "Vuna/Target/Native/DirectEffect.vuna"
let v_isMachineNode = (fun (mc0 : string) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc1 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__184) -> ((Vuna_dIr_dSym.v_irRtSymText dtb__184) = mc0)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__185, dtb__186) -> ((Vuna_dIr_dSym.v_irRtSymText dtb__185) = mc0)
  | _ -> false
))

# 824 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_mentionsMachine = (fun (fuel : int) (text : string) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (if ((v_isMachineNode text) e) then true else (((B_dData_dList.v_foldl (fun (acc : bool) (c : Vuna_dIr_dModel.t_Ir) -> (if acc then true else (((v_mentionsMachine (fuel - 1)) text) c)))) false) (Vuna_dIr_dModel.v_irChildren e)))))

# 838 "Vuna/Target/Native/DirectEffect.vuna"
let v_noResumeIn = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (Core.v_not (((v_mentionsMachine fuel) "@ir@d@resume") e)) then (Core.v_not (((v_mentionsMachine fuel) "@ir@d@resumeNt") e)) else false))

# 842 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_everyPathResumes = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then false else (match e with
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__187, dtb__188) -> ((Vuna_dIr_dSym.v_irRtSymText dtb__187) = "@ir@d@resume")
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__189, dtb__190, dtb__191, dtb__192) -> (if ((v_noResumeIn (fuel - 1)) dtb__191) then ((v_allAltResumes (fuel - 1)) dtb__192) else false)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__193, dtb__194, dtb__195, dtb__196, dtb__197) -> (if (if (if ((v_noResumeIn (fuel - 1)) dtb__193) then ((v_altMResumes (fuel - 1)) dtb__195) else false) then ((v_altMResumes (fuel - 1)) dtb__196) else false) then ((v_altMResumes (fuel - 1)) dtb__197) else false)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__198, dtb__199, dtb__200) -> (if (if ((v_noResumeIn (fuel - 1)) dtb__198) then ((v_everyPathResumes (fuel - 1)) dtb__199) else false) then ((v_everyPathResumes (fuel - 1)) dtb__200) else false)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__201, dtb__202, dtb__203) -> (if ((v_noResumeIn (fuel - 1)) dtb__202) then ((v_everyPathResumes (fuel - 1)) dtb__203) else false)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__204, dtb__205, dtb__206) -> ((v_everyPathResumes (fuel - 1)) dtb__206)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__207) -> ((v_everyPathResumes (fuel - 1)) dtb__207)
  | _ -> false
)))
# 858 "Vuna/Target/Native/DirectEffect.vuna"
and v_allAltResumes = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (((B_dData_dList.v_foldl (fun (acc : bool) (a : Vuna_dIr_dModel.t_IrAlt) -> (if acc then ((v_everyPathResumes (fuel - 1)) (Vuna_dIr_dModel.v_irAltBodyOf a)) else false))) true) alts))
# 862 "Vuna/Target/Native/DirectEffect.vuna"
and v_altMResumes = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__208) -> ((v_everyPathResumes (mc0 - 1)) (Vuna_dIr_dModel.v_irAltBodyOf dtb__208))
  | B_dData_dMaybe.C_Maybe_Nothing -> true
  | _ -> failwith "DT: impossible branch"
))

# 816 "Vuna/Target/Native/DirectEffect.vuna"
let v_inlineClause = (fun (rw : t_ClauseRewrite) -> (if (if (if ((rw).f_ClauseRewrite_crUses = 1) then (Core.v_not (rw).f_ClauseRewrite_crNonTail) else false) then (Core.v_not (((v_mentionsMachine (64 + (8 * (Vuna_dIr_dModel.v_irSize (rw).f_ClauseRewrite_crBody)))) "@ir@d@self") (rw).f_ClauseRewrite_crBody)) else false) then ((v_everyPathResumes (64 + (8 * (Vuna_dIr_dModel.v_irSize (rw).f_ClauseRewrite_crBody)))) (rw).f_ClauseRewrite_crBody) else false))

# 1092 "Vuna/Target/Native/DirectEffect.vuna"
let v_isAbortResult = (fun (mc0 : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__209) -> (match dtb__209 with
  | Vuna_dIr_dModel.C_IrTy_IrTyRef (dtb__210) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyArray (dtb__211) -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyFloat -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyBool -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyStr -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | Vuna_dIr_dModel.C_IrTy_IrTyData (dtb__212, dtb__213) -> (dtb__212 <> Vuna_dIr_dModel.v_irEffTypeName)
  | _ -> false
)
  | _ -> false
))

# 1103 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_stripClauseWrap = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__214, dtb__215, dtb__216) -> (match dtb__215 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__217) -> (match dtb__217 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__218) -> (match dtb__218 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (v_stripClauseWrap dtb__216)
  | _ -> mc0
)
  | _ -> mc0
)
  | _ -> mc0
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__219, dtb__220, dtb__221) -> (v_stripClauseWrap dtb__221)
  | _ -> mc0
))

# 112 "Vuna/Target/Native/DirectEffect.vuna"
let v_globalClauseOf = (fun (opH : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__222) -> (Core.C_List__x58__x58_ (dtb__222, Core.C_List_Nil))
  | _ -> Core.C_List_Nil
))

# 68 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGlobalsOf = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then Core.C_List_Nil else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__223, dtb__224, dtb__225) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let inner = ((v_clauseGlobalsOfList (fuel - 1)) args) in (match head with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__226) -> (if (if (v_isExpandableCombinator dtb__226) then ((B_dData_dList.v_length args) = 7) else false) then (match ((v_nthIr (v_opHIndex dtb__226)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__227) -> ((B_dData_dList.v_append (v_globalClauseOf dtb__227)) inner)
  | B_dData_dMaybe.C_Maybe_Nothing -> inner
  | _ -> failwith "DT: impossible branch"
) else inner)
  | _ -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) head)) inner)
)))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__228, dtb__229, dtb__230, dtb__231) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__231)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__232, dtb__233, dtb__234, dtb__235) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__232)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__236, dtb__237, dtb__238, dtb__239) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__236)) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__238))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__240, dtb__241) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__241)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__242, dtb__243, dtb__244) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__244)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__245, dtb__246, dtb__247) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__246)) ((v_clauseGlobalsOf (fuel - 1)) dtb__247))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__248, dtb__249, dtb__250) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__250)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__251) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__251)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__252, dtb__253, dtb__254) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__252)) ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__253)) ((v_clauseGlobalsOf (fuel - 1)) dtb__254)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__255, dtb__256, dtb__257, dtb__258) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__257)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__258))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__259, dtb__260, dtb__261, dtb__262, dtb__263) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__259)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__261)) ((B_dData_dList.v_append ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__262)) ((v_clauseGlobalsOfAltM (fuel - 1)) dtb__263))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__264) -> ((v_clauseGlobalsOfList (fuel - 1)) dtb__264)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__265, dtb__266, dtb__267, dtb__268, dtb__269) -> ((v_clauseGlobalsOf (fuel - 1)) dtb__269)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__270) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__271) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__272) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__273) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__274) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__275) -> Core.C_List_Nil
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__276) -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)))
# 120 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__277, dtb__278) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) dtb__277)) ((v_clauseGlobalsOfList (fuel - 1)) dtb__278))
  | _ -> failwith "DT: impossible branch"
)))
# 131 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match fs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__279, dtb__280) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__279))) ((v_clauseGlobalsOfFields (fuel - 1)) dtb__280))
  | _ -> failwith "DT: impossible branch"
)))
# 142 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then Core.C_List_Nil else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__281, dtb__282) -> ((B_dData_dList.v_append ((v_clauseGlobalsOf (fuel - 1)) (dtb__281).Vuna_dIr_dModel.f_IrAlt_irAltBody)) ((v_clauseGlobalsOfAlts (fuel - 1)) dtb__282))
  | _ -> failwith "DT: impossible branch"
)))
# 153 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseGlobalsOfAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then Core.C_List_Nil else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__283) -> ((v_clauseGlobalsOf (fuel - 1)) (dtb__283).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 164 "Vuna/Target/Native/DirectEffect.vuna"
let v_clauseGlobalsOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (match (Vuna_dIr_dModel.v_irDefBody d) with
  | B_dData_dMaybe.C_Maybe_Nothing -> Core.C_List_Nil
  | B_dData_dMaybe.C_Maybe_Just (dtb__284) -> ((v_clauseGlobalsOf (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__284)))) dtb__284)
  | _ -> failwith "DT: impossible branch"
))

# 1113 "Vuna/Target/Native/DirectEffect.vuna"
let v_isRuntimeBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased))

# 1109 "Vuna/Target/Native/DirectEffect.vuna"
let v_runtimeBindersOf = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter v_isRuntimeBinder) bs))

# 1117 "Vuna/Target/Native/DirectEffect.vuna"
let v_isFunBinder = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__285) -> (match dtb__285 with
  | Vuna_dIr_dModel.C_IrTy_IrTyFun (dtb__286, dtb__287) -> true
  | _ -> false
)
  | _ -> false
)))

# 1124 "Vuna/Target/Native/DirectEffect.vuna"
let v_isVarOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (x : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap x) with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__288) -> ((Vuna_dIr_dModel.v_sameBinderId dtb__288) k)
  | _ -> false
))

# 1165 "Vuna/Target/Native/DirectEffect.vuna"
let v_addUses = (fun (a : int) (b : int) -> (if ((a + b) <= 1) then (B_dData_dMaybe.C_Maybe_Just ((a + b))) else B_dData_dMaybe.C_Maybe_Nothing))

# 1169 "Vuna/Target/Native/DirectEffect.vuna"
let v_maxUses = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 1174 "Vuna/Target/Native/DirectEffect.vuna"
let v_resumeArgsOf = (fun (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut5 = head in (match nd_uscrut5 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__289) -> (match dtb__289 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__290) -> (match dtb__290 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtErase -> (match args with
  | Core.C_List__x58__x58_ (dtb__291, dtb__292) -> (if ((v_isVarOf k) dtb__291) then (B_dData_dMaybe.C_Maybe_Just (dtb__292)) else B_dData_dMaybe.C_Maybe_Nothing)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__293) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__293) k) then (B_dData_dMaybe.C_Maybe_Just (args)) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))))))

# 1621 "Vuna/Target/Native/DirectEffect.vuna"
let v_residualContract = (fun (mc0 : Base_dRuntimeSym.t_IrRtContractSym) -> (match mc0 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectHandleId -> true
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> true
  | _ -> false
))

# 1594 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_residualExpr = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__294) -> false
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__295) -> false
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__296) -> false
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__297) -> false
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__298) -> (match dtb__298 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__299) -> (v_residualContract dtb__299)
  | _ -> false
)
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__300) -> false
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__301, dtb__302, dtb__303, dtb__304, dtb__305) -> (v_residualExpr dtb__305)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__306) -> (v_anyResidual dtb__306)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__307, dtb__308, dtb__309, dtb__310, dtb__311) -> (if (v_residualExpr dtb__307) then true else (if (v_residualAltM dtb__309) then true else (if (v_residualAltM dtb__310) then true else (v_residualAltM dtb__311))))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__312, dtb__313, dtb__314, dtb__315) -> (if (v_residualExpr dtb__314) then true else (v_anyResidualAlts dtb__315))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__316, dtb__317, dtb__318) -> (if (v_residualExpr dtb__316) then true else (if (v_residualExpr dtb__317) then true else (v_residualExpr dtb__318)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__319) -> (v_residualExpr dtb__319)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__320, dtb__321, dtb__322) -> (if (v_residualExpr dtb__321) then true else (v_residualExpr dtb__322))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__323, dtb__324, dtb__325) -> (v_residualExpr dtb__325)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__326, dtb__327, dtb__328) -> (if (v_residualExpr dtb__327) then true else (v_residualExpr dtb__328))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__329, dtb__330, dtb__331) -> (v_residualExpr dtb__331)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__332, dtb__333, dtb__334, dtb__335) -> (if (v_residualExpr dtb__332) then true else (v_anyResidualFields dtb__334))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__336, dtb__337, dtb__338, dtb__339) -> (v_residualExpr dtb__336)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__340, dtb__341, dtb__342, dtb__343) -> (v_anyResidual dtb__343)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__344, dtb__345) -> (match dtb__344 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__346) -> (if (v_residualContract dtb__346) then true else (v_anyResidual dtb__345))
  | _ -> (v_anyResidual dtb__345)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__347) -> (v_isHandlerCombinator dtb__347)
  | _ -> failwith "DT: impossible branch"
))
# 1628 "Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidual = (fun (mc0 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__348, dtb__349) -> (if (v_residualExpr dtb__348) then true else (v_anyResidual dtb__349))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1633 "Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualFields = (fun (mc0 : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__350, dtb__351) -> (if (v_residualExpr (B_dData_dTuple_dOps.v_secondOf dtb__350)) then true else (v_anyResidualFields dtb__351))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1638 "Vuna/Target/Native/DirectEffect.vuna"
and v_anyResidualAlts = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__352, dtb__353) -> (if (v_residualExpr (dtb__352).Vuna_dIr_dModel.f_IrAlt_irAltBody) then true else (v_anyResidualAlts dtb__353))
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))
# 1643 "Vuna/Target/Native/DirectEffect.vuna"
and v_residualAltM = (fun (mc0 : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (match mc0 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__354) -> (v_residualExpr (dtb__354).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | B_dData_dMaybe.C_Maybe_Nothing -> false
  | _ -> failwith "DT: impossible branch"
))

# 1585 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_anyDefResidual = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__355, dtb__356) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__355) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_anyDefResidual dtb__356)
  | B_dData_dMaybe.C_Maybe_Just (dtb__357) -> (if (v_residualExpr dtb__357) then true else (v_anyDefResidual dtb__356))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> false
  | _ -> failwith "DT: impossible branch"
))

# 1651 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_usesBinder = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then 0 else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__358) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__358) k) then 1 else 0)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__359, dtb__360, dtb__361, dtb__362) -> (((v_usesList (fuel - 1)) k) dtb__362)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__363, dtb__364, dtb__365, dtb__366) -> (((v_usesBinder (fuel - 1)) k) dtb__363)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__367, dtb__368, dtb__369, dtb__370) -> ((((v_usesBinder (fuel - 1)) k) dtb__367) + (((v_usesFields (fuel - 1)) k) dtb__369))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__371, dtb__372) -> (((v_usesList (fuel - 1)) k) dtb__372)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__373, dtb__374, dtb__375) -> (((v_usesBinder (fuel - 1)) k) dtb__375)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__376, dtb__377, dtb__378) -> ((((v_usesBinder (fuel - 1)) k) dtb__377) + (((v_usesBinder (fuel - 1)) k) dtb__378))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__379, dtb__380, dtb__381) -> (((v_usesBinder (fuel - 1)) k) dtb__381)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__382, dtb__383, dtb__384) -> ((((v_usesBinder (fuel - 1)) k) dtb__383) + (((v_usesBinder (fuel - 1)) k) dtb__384))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__385) -> (((v_usesBinder (fuel - 1)) k) dtb__385)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__386, dtb__387, dtb__388) -> ((((v_usesBinder (fuel - 1)) k) dtb__386) + ((((v_usesBinder (fuel - 1)) k) dtb__387) + (((v_usesBinder (fuel - 1)) k) dtb__388)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__389, dtb__390, dtb__391, dtb__392) -> ((((v_usesBinder (fuel - 1)) k) dtb__391) + (((v_usesAlts (fuel - 1)) k) dtb__392))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__393, dtb__394, dtb__395, dtb__396, dtb__397) -> ((((v_usesBinder (fuel - 1)) k) dtb__393) + ((((v_usesAltM (fuel - 1)) k) dtb__395) + ((((v_usesAltM (fuel - 1)) k) dtb__396) + (((v_usesAltM (fuel - 1)) k) dtb__397))))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__398) -> (((v_usesList (fuel - 1)) k) dtb__398)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__399, dtb__400, dtb__401, dtb__402, dtb__403) -> (((v_usesBinder (fuel - 1)) k) dtb__403)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__404) -> 0
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__405) -> 0
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__406) -> 0
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__407) -> 0
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__408) -> 0
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__409) -> 0
  | _ -> failwith "DT: impossible branch"
)))
# 1680 "Vuna/Target/Native/DirectEffect.vuna"
and v_usesList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then 0 else (match xs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__410, dtb__411) -> ((((v_usesBinder (fuel - 1)) k) dtb__410) + (((v_usesList (fuel - 1)) k) dtb__411))
  | _ -> failwith "DT: impossible branch"
)))
# 1690 "Vuna/Target/Native/DirectEffect.vuna"
and v_usesFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then 0 else (match fs with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__412, dtb__413) -> ((((v_usesBinder (fuel - 1)) k) (B_dData_dTuple_dOps.v_secondOf dtb__412)) + (((v_usesFields (fuel - 1)) k) dtb__413))
  | _ -> failwith "DT: impossible branch"
)))
# 1700 "Vuna/Target/Native/DirectEffect.vuna"
and v_usesAlts = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then 0 else (match alts with
  | Core.C_List_Nil -> 0
  | Core.C_List__x58__x58_ (dtb__414, dtb__415) -> ((((v_usesBinder (fuel - 1)) k) (dtb__414).Vuna_dIr_dModel.f_IrAlt_irAltBody) + (((v_usesAlts (fuel - 1)) k) dtb__415))
  | _ -> failwith "DT: impossible branch"
)))
# 1710 "Vuna/Target/Native/DirectEffect.vuna"
and v_usesAltM = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then 0 else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> 0
  | B_dData_dMaybe.C_Maybe_Just (dtb__416) -> (((v_usesBinder (fuel - 1)) k) (dtb__416).Vuna_dIr_dModel.f_IrAlt_irAltBody)
  | _ -> failwith "DT: impossible branch"
)))

# 288 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_allForwardable = (fun (mc0 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc1 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__417, dtb__418) -> (let n = (((v_usesBinder (64 + (8 * (Vuna_dIr_dModel.v_irSize mc1)))) dtb__417) mc1) in (if (if (n <= 1) then true else (if (v_isScalarBinder dtb__417) then (n <= 4) else false)) then ((v_allForwardable dtb__418) mc1) else false))
  | Core.C_List_Nil -> true
  | _ -> failwith "DT: impossible branch"
))

# 268 "Vuna/Target/Native/DirectEffect.vuna"
let v_wrapperOfDef = (fun (d : Vuna_dIr_dModel.t_IrDef) -> (let nd_uscrut1 = (Vuna_dIr_dModel.v_irDefBody d) in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__419) -> (match dtb__419 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__420, dtb__421, dtb__422) -> (let rbs = (v_runtimeBindersOf dtb__420) in (let p = (Vuna_dIr_dAnalysis.v_flattenApp dtb__422) in (match (B_dData_dTuple_dOps.v_firstOf p) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__423) -> (if (if (v_isHandlerCombinator dtb__423) then ((v_allForwardable rbs) dtb__422) else false) then (B_dData_dMaybe.C_Maybe_Just ({ f_Wrapper_wrBinders = rbs; f_Wrapper_wrBody = dtb__422 })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)))
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)))

# 304 "Vuna/Target/Native/DirectEffect.vuna"
let[@tail_mod_cons] rec v_collectWrappers = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__424, dtb__425) -> (match (v_wrapperOfDef dtb__424) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__426) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.v_irDefName dtb__424); B_dData_dTuple.f_Tuple2_t2_u1 = dtb__426 }, (v_collectWrappers dtb__425)))
  | B_dData_dMaybe.C_Maybe_Nothing -> (v_collectWrappers dtb__425)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 589 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_inlineWrappers = (fun (fuel : int) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (if (fuel <= 0) then defs else (let ws = (v_collectWrappers defs) in (let p = ((v_inlineDefsOnce ws) defs) in (if (B_dData_dTuple_dOps.v_secondOf p) then ((v_inlineWrappers (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) else defs)))))

# 1012 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_betaReduceAll = (fun (fuel : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then e else (match e with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__427, dtb__428, dtb__429) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let h = ((v_betaReduceAll (fuel - 1)) (B_dData_dTuple_dOps.v_firstOf p)) in (let args = ((v_betaReduceList (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf p)) in (match h with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__430, dtb__431, dtb__432) -> (match ((v_zipBinderArgs (v_runtimeBindersOf dtb__430)) args) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__433) -> (if ((v_allForwardable (v_runtimeBindersOf dtb__430)) dtb__432) then ((v_betaReduceAll (fuel - 1)) (((v_substArgs (64 + (8 * ((Vuna_dIr_dModel.v_irSize dtb__432) + (v_irSizeOfList args))))) dtb__433) dtb__432)) else ((Vuna_dIr_dSynthetic.v_applyAllIr h) args))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((Vuna_dIr_dSynthetic.v_applyAllIr h) args)
))))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__434, dtb__435, dtb__436, dtb__437) -> (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__434, dtb__435, dtb__436, ((v_betaReduceList (fuel - 1)) dtb__437)))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__438, dtb__439, dtb__440, dtb__441) -> (Vuna_dIr_dModel.C_Ir_IrProj (((v_betaReduceAll (fuel - 1)) dtb__438), dtb__439, dtb__440, dtb__441))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__442, dtb__443, dtb__444, dtb__445) -> (Vuna_dIr_dModel.C_Ir_IrRecUpd (((v_betaReduceAll (fuel - 1)) dtb__442), dtb__443, ((v_betaReduceFields (fuel - 1)) dtb__444), dtb__445))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__446, dtb__447) -> (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__446, ((v_betaReduceList (fuel - 1)) dtb__447)))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__448, dtb__449, dtb__450) -> (Vuna_dIr_dModel.C_Ir_IrCast (dtb__448, dtb__449, ((v_betaReduceAll (fuel - 1)) dtb__450)))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__451, dtb__452, dtb__453) -> (Vuna_dIr_dModel.C_Ir_IrLet (dtb__451, ((v_betaReduceAll (fuel - 1)) dtb__452), ((v_betaReduceAll (fuel - 1)) dtb__453)))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__454, dtb__455, dtb__456) -> (Vuna_dIr_dModel.C_Ir_IrLam (dtb__454, dtb__455, ((v_betaReduceAll (fuel - 1)) dtb__456)))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__457) -> (Vuna_dIr_dModel.C_Ir_IrTail (((v_betaReduceAll (fuel - 1)) dtb__457)))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__458, dtb__459, dtb__460) -> (Vuna_dIr_dModel.C_Ir_IrIf (((v_betaReduceAll (fuel - 1)) dtb__458), ((v_betaReduceAll (fuel - 1)) dtb__459), ((v_betaReduceAll (fuel - 1)) dtb__460)))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__461, dtb__462, dtb__463, dtb__464) -> (Vuna_dIr_dModel.C_Ir_IrCase (dtb__461, dtb__462, ((v_betaReduceAll (fuel - 1)) dtb__463), ((v_betaReduceAlts (fuel - 1)) dtb__464)))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__465, dtb__466, dtb__467, dtb__468, dtb__469) -> (Vuna_dIr_dModel.C_Ir_IrNatCase (((v_betaReduceAll (fuel - 1)) dtb__465), dtb__466, ((v_betaReduceAltM (fuel - 1)) dtb__467), ((v_betaReduceAltM (fuel - 1)) dtb__468), ((v_betaReduceAltM (fuel - 1)) dtb__469)))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__470) -> (Vuna_dIr_dModel.C_Ir_IrConcatMany (((v_betaReduceList (fuel - 1)) dtb__470)))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__471, dtb__472, dtb__473, dtb__474, dtb__475) -> (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__471, dtb__472, dtb__473, dtb__474, ((v_betaReduceAll (fuel - 1)) dtb__475)))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__476) -> e
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__477) -> e
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__478) -> e
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__479) -> e
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__480) -> e
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__481) -> e
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__482) -> e
  | _ -> failwith "DT: impossible branch"
)))
# 1051 "Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceList = (fun (fuel : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then xs else (match xs with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__483, dtb__484) -> (Core.C_List__x58__x58_ (((v_betaReduceAll (fuel - 1)) dtb__483), ((v_betaReduceList (fuel - 1)) dtb__484)))
  | _ -> failwith "DT: impossible branch"
)))
# 1061 "Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceFields = (fun (fuel : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then fs else (let nd_uscrut2 = fs in (match nd_uscrut2 with
  | Core.C_List__x58__x58_ (dtb__485, dtb__486) -> (match dtb__485 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__487; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__488 } -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__487; B_dData_dTuple.f_Tuple2_t2_u1 = ((v_betaReduceAll (fuel - 1)) dtb__488) }, ((v_betaReduceFields (fuel - 1)) dtb__486)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))))
# 1071 "Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAlts = (fun (fuel : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then alts else (match alts with
  | Core.C_List_Nil -> Core.C_List_Nil
  | Core.C_List__x58__x58_ (dtb__489, dtb__490) -> (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__489).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__489).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__489).Vuna_dIr_dModel.f_IrAlt_irAltBody) }, ((v_betaReduceAlts (fuel - 1)) dtb__490)))
  | _ -> failwith "DT: impossible branch"
)))
# 1081 "Vuna/Target/Native/DirectEffect.vuna"
and v_betaReduceAltM = (fun (fuel : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then m else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__491) -> (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__491).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__491).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = ((v_betaReduceAll (fuel - 1)) (dtb__491).Vuna_dIr_dModel.f_IrAlt_irAltBody) }))
  | _ -> failwith "DT: impossible branch"
)))

# 1131 "Vuna/Target/Native/DirectEffect.vuna"
let v_kFreeAt = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> ((((v_usesBinder fuel) k) e) = 0))

# 1191 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_clauseGo = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match e with
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__492) -> (if ((Vuna_dIr_dModel.v_sameBinderId dtb__492) k) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__493) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__494) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__495) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__496) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__497) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__498) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false }))
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__499, dtb__500, dtb__501) -> ((((v_clauseApp (fuel - 1)) isTail) k) e)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__502, dtb__503, dtb__504) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__503) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__505) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__504) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__506) -> (match ((v_addUses (dtb__505).f_ClauseRewrite_crUses) (dtb__506).f_ClauseRewrite_crUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__507) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__502, (dtb__505).f_ClauseRewrite_crBody, (dtb__506).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__507; f_ClauseRewrite_crNonTail = (if (dtb__505).f_ClauseRewrite_crNonTail then true else (dtb__506).f_ClauseRewrite_crNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__508, dtb__509, dtb__510) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__508) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__511) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__509) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__512) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__510) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__513) -> (match ((v_addUses (dtb__511).f_ClauseRewrite_crUses) ((v_maxUses (dtb__512).f_ClauseRewrite_crUses) (dtb__513).f_ClauseRewrite_crUses)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__514) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrIf ((dtb__511).f_ClauseRewrite_crBody, (dtb__512).f_ClauseRewrite_crBody, (dtb__513).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__514; f_ClauseRewrite_crNonTail = (if (dtb__511).f_ClauseRewrite_crNonTail then true else (if (dtb__512).f_ClauseRewrite_crNonTail then true else (dtb__513).f_ClauseRewrite_crNonTail)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__515, dtb__516, dtb__517, dtb__518) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__517) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__519) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__518) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__520) -> (match ((v_addUses (dtb__519).f_ClauseRewrite_crUses) (dtb__520).f_AltsRewrite_asUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__521) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__515, dtb__516, (dtb__519).f_ClauseRewrite_crBody, (dtb__520).f_AltsRewrite_asItems)); f_ClauseRewrite_crUses = dtb__521; f_ClauseRewrite_crNonTail = (if (dtb__519).f_ClauseRewrite_crNonTail then true else (dtb__520).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__522, dtb__523, dtb__524, dtb__525, dtb__526) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__522) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__527) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__524) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__528) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__525) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__529) -> (match ((((v_clauseAltM (fuel - 1)) isTail) k) dtb__526) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__530) -> (match ((v_addUses (dtb__527).f_ClauseRewrite_crUses) ((v_maxUses (dtb__528).f_AltRewrite_atUses) ((v_maxUses (dtb__529).f_AltRewrite_atUses) (dtb__530).f_AltRewrite_atUses))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__531) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrNatCase ((dtb__527).f_ClauseRewrite_crBody, dtb__523, (dtb__528).f_AltRewrite_atAlt, (dtb__529).f_AltRewrite_atAlt, (dtb__530).f_AltRewrite_atAlt)); f_ClauseRewrite_crUses = dtb__531; f_ClauseRewrite_crNonTail = (if (dtb__527).f_ClauseRewrite_crNonTail then true else (if (dtb__528).f_AltRewrite_atNonTail then true else (if (dtb__529).f_AltRewrite_atNonTail then true else (dtb__530).f_AltRewrite_atNonTail))) }))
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
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__532, dtb__533, dtb__534) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) dtb__534) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__535) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__532, dtb__533, (dtb__535).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__535).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__535).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__536) -> (match ((((v_clauseGo (fuel - 1)) true) k) dtb__536) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__537) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrTail ((dtb__537).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__537).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__537).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__538, dtb__539, dtb__540, dtb__541) -> (match (((v_clauseList (fuel - 1)) k) dtb__541) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__542) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__538, dtb__539, dtb__540, (dtb__542).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__542).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__542).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__543, dtb__544, dtb__545, dtb__546) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__543) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__547) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrProj ((dtb__547).f_ClauseRewrite_crBody, dtb__544, dtb__545, dtb__546)); f_ClauseRewrite_crUses = (dtb__547).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__547).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__548, dtb__549, dtb__550, dtb__551) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__548) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__552) -> (match (((v_clauseFields (fuel - 1)) k) dtb__550) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__553) -> (match ((v_addUses (dtb__552).f_ClauseRewrite_crUses) (dtb__553).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__554) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((dtb__552).f_ClauseRewrite_crBody, dtb__549, (dtb__553).f_FieldsRewrite_frItems, dtb__551)); f_ClauseRewrite_crUses = dtb__554; f_ClauseRewrite_crNonTail = (if (dtb__552).f_ClauseRewrite_crNonTail then true else (dtb__553).f_FieldsRewrite_frNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__555) -> (match (((v_clauseList (fuel - 1)) k) dtb__555) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__556) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((dtb__556).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__556).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__556).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__557, dtb__558) -> (match (((v_clauseList (fuel - 1)) k) dtb__558) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__559) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__557, (dtb__559).f_ListRewrite_lrItems)); f_ClauseRewrite_crUses = (dtb__559).f_ListRewrite_lrUses; f_ClauseRewrite_crNonTail = (dtb__559).f_ListRewrite_lrNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__560, dtb__561, dtb__562) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__563, dtb__564, dtb__565, dtb__566, dtb__567) -> (if (((v_kFreeAt (fuel - 1)) k) e) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = e; f_ClauseRewrite_crUses = 0; f_ClauseRewrite_crNonTail = false })) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> failwith "DT: impossible branch"
)))
# 1293 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseApp = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (match ((v_resumeArgsOf k) e) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__568) -> (let nd_uscrut6 = dtb__568 in (match nd_uscrut6 with
  | Core.C_List__x58__x58_ (dtb__569, dtb__570) -> (match dtb__570 with
  | Core.C_List_Nil -> (if (((v_kFreeAt (fuel - 1)) k) dtb__569) then (let sym = (if isTail then Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResume else Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDResumeNt) in (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (sym)), (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrVar (k)), (Core.C_List__x58__x58_ (dtb__569, Core.C_List_Nil)))))); f_ClauseRewrite_crUses = 1; f_ClauseRewrite_crNonTail = (Core.v_not isTail) }))) else B_dData_dMaybe.C_Maybe_Nothing)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
)
  | _ -> B_dData_dMaybe.C_Maybe_Nothing
))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_clauseListApp (fuel - 1)) k) e)
  | _ -> failwith "DT: impossible branch"
))
# 1309 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseListApp = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args = (B_dData_dTuple_dOps.v_secondOf p) in (match ((((v_clauseGo (fuel - 1)) false) k) head) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__571) -> (match (((v_clauseList (fuel - 1)) k) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__572) -> (match ((v_addUses (dtb__571).f_ClauseRewrite_crUses) (dtb__572).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__573) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = ((Vuna_dIr_dSynthetic.v_applyAllIr (dtb__571).f_ClauseRewrite_crBody) (dtb__572).f_ListRewrite_lrItems); f_ClauseRewrite_crUses = dtb__573; f_ClauseRewrite_crNonTail = (if (dtb__571).f_ClauseRewrite_crNonTail then true else (dtb__572).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))))
# 1328 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseList = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match xs with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = Core.C_List_Nil; f_ListRewrite_lrUses = 0; f_ListRewrite_lrNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__574, dtb__575) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__574) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__576) -> (match (((v_clauseList (fuel - 1)) k) dtb__575) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__577) -> (match ((v_addUses (dtb__576).f_ClauseRewrite_crUses) (dtb__577).f_ListRewrite_lrUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__578) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ListRewrite_lrItems = (Core.C_List__x58__x58_ ((dtb__576).f_ClauseRewrite_crBody, (dtb__577).f_ListRewrite_lrItems)); f_ListRewrite_lrUses = dtb__578; f_ListRewrite_lrNonTail = (if (dtb__576).f_ClauseRewrite_crNonTail then true else (dtb__577).f_ListRewrite_lrNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1347 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseFields = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = fs in (match nd_uscrut3 with
  | Core.C_List__x58__x58_ (dtb__579, dtb__580) -> (match dtb__579 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__581; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__582 } -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__582) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__583) -> (match (((v_clauseFields (fuel - 1)) k) dtb__580) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__584) -> (match ((v_addUses (dtb__583).f_ClauseRewrite_crUses) (dtb__584).f_FieldsRewrite_frUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__585) -> (B_dData_dMaybe.C_Maybe_Just ({ f_FieldsRewrite_frItems = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__581; B_dData_dTuple.f_Tuple2_t2_u1 = (dtb__583).f_ClauseRewrite_crBody }, (dtb__584).f_FieldsRewrite_frItems)); f_FieldsRewrite_frUses = dtb__585; f_FieldsRewrite_frNonTail = (if (dtb__583).f_ClauseRewrite_crNonTail then true else (dtb__584).f_FieldsRewrite_frNonTail) }))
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
# 1366 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAlts = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match alts with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = Core.C_List_Nil; f_AltsRewrite_asUses = 0; f_AltsRewrite_asNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__586, dtb__587) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__586).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__588) -> (match ((((v_clauseAlts (fuel - 1)) isTail) k) dtb__587) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__589) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__586).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__586).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__588).f_ClauseRewrite_crBody }, (dtb__589).f_AltsRewrite_asItems)); f_AltsRewrite_asUses = ((v_maxUses (dtb__588).f_ClauseRewrite_crUses) (dtb__589).f_AltsRewrite_asUses); f_AltsRewrite_asNonTail = (if (dtb__588).f_ClauseRewrite_crNonTail then true else (dtb__589).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 1382 "Vuna/Target/Native/DirectEffect.vuna"
and v_clauseAltM = (fun (fuel : int) (isTail : bool) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = B_dData_dMaybe.C_Maybe_Nothing; f_AltRewrite_atUses = 0; f_AltRewrite_atNonTail = false }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__590) -> (match ((((v_clauseGo (fuel - 1)) isTail) k) (dtb__590).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__591) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__590).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__590).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__591).f_ClauseRewrite_crBody })); f_AltRewrite_atUses = (dtb__591).f_ClauseRewrite_crUses; f_AltRewrite_atNonTail = (dtb__591).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 903 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_answerGo = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (let nd_uscrut3 = e in (match nd_uscrut3 with
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__592) -> (match (((v_answerGo (fuel - 1)) k) dtb__592) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__593) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrTail ((dtb__593).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__593).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__593).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__594, dtb__595, dtb__596) -> (match (((v_answerGo (fuel - 1)) k) dtb__596) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__597) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__594, dtb__595, (dtb__597).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = (dtb__597).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__597).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__598, dtb__599, dtb__600) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__599) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__601) -> (match (((v_answerGo (fuel - 1)) k) dtb__600) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__602) -> (match ((v_addUses (dtb__601).f_ClauseRewrite_crUses) (dtb__602).f_ClauseRewrite_crUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__603) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__598, (dtb__601).f_ClauseRewrite_crBody, (dtb__602).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__603; f_ClauseRewrite_crNonTail = (if (dtb__601).f_ClauseRewrite_crNonTail then true else (dtb__602).f_ClauseRewrite_crNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__604, dtb__605, dtb__606) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__604) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__607) -> (match (((v_answerGo (fuel - 1)) k) dtb__605) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__608) -> (match (((v_answerGo (fuel - 1)) k) dtb__606) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__609) -> (match ((v_addUses (dtb__607).f_ClauseRewrite_crUses) ((v_maxUses (dtb__608).f_ClauseRewrite_crUses) (dtb__609).f_ClauseRewrite_crUses)) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__610) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrIf ((dtb__607).f_ClauseRewrite_crBody, (dtb__608).f_ClauseRewrite_crBody, (dtb__609).f_ClauseRewrite_crBody)); f_ClauseRewrite_crUses = dtb__610; f_ClauseRewrite_crNonTail = (if (dtb__607).f_ClauseRewrite_crNonTail then true else (if (dtb__608).f_ClauseRewrite_crNonTail then true else (dtb__609).f_ClauseRewrite_crNonTail)) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__611, dtb__612, dtb__613, dtb__614, dtb__615) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__611) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__616) -> (match (((v_answerAltM (fuel - 1)) k) dtb__613) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__617) -> (match (((v_answerAltM (fuel - 1)) k) dtb__614) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__618) -> (match (((v_answerAltM (fuel - 1)) k) dtb__615) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__619) -> (match ((v_addUses (dtb__616).f_ClauseRewrite_crUses) ((v_maxUses (dtb__617).f_AltRewrite_atUses) ((v_maxUses (dtb__618).f_AltRewrite_atUses) (dtb__619).f_AltRewrite_atUses))) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__620) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrNatCase ((dtb__616).f_ClauseRewrite_crBody, dtb__612, (dtb__617).f_AltRewrite_atAlt, (dtb__618).f_AltRewrite_atAlt, (dtb__619).f_AltRewrite_atAlt)); f_ClauseRewrite_crUses = dtb__620; f_ClauseRewrite_crNonTail = (if (dtb__616).f_ClauseRewrite_crNonTail then true else (if (dtb__617).f_AltRewrite_atNonTail then true else (if (dtb__618).f_AltRewrite_atNonTail then true else (dtb__619).f_AltRewrite_atNonTail))) }))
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
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__621, dtb__622, dtb__623, dtb__624) -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__623) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__625) -> (match (((v_answerAlts (fuel - 1)) k) dtb__624) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__626) -> (match ((v_addUses (dtb__625).f_ClauseRewrite_crUses) (dtb__626).f_AltsRewrite_asUses) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__627) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__621, dtb__622, (dtb__625).f_ClauseRewrite_crBody, (dtb__626).f_AltsRewrite_asItems)); f_ClauseRewrite_crUses = dtb__627; f_ClauseRewrite_crNonTail = (if (dtb__625).f_ClauseRewrite_crNonTail then true else (dtb__626).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__628, dtb__629, dtb__630, dtb__631) -> (match dtb__631 with
  | Core.C_List__x58__x58_ (dtb__632, dtb__633) -> (match dtb__632 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__634, dtb__635, dtb__636) -> (match dtb__633 with
  | Core.C_List_Nil -> (if (if (dtb__628 = Vuna_dIr_dModel.v_irEffTypeName) then (dtb__629 = Vuna_dIr_dModel.v_irEffMkCtor) else false) then (let nd_uscrut15 = (v_runtimeBindersOf dtb__634) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__637, dtb__638) -> (match dtb__638 with
  | Core.C_List_Nil -> (match ((((v_clauseGo (fuel - 1)) false) k) dtb__636) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__639) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseRewrite_crBody = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__628, dtb__629, dtb__630, (Core.C_List__x58__x58_ ((Vuna_dIr_dModel.C_Ir_IrLam (dtb__634, dtb__635, (dtb__639).f_ClauseRewrite_crBody)), Core.C_List_Nil)))); f_ClauseRewrite_crUses = (dtb__639).f_ClauseRewrite_crUses; f_ClauseRewrite_crNonTail = (dtb__639).f_ClauseRewrite_crNonTail }))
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
# 982 "Vuna/Target/Native/DirectEffect.vuna"
and v_answerAlts = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match alts with
  | Core.C_List_Nil -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = Core.C_List_Nil; f_AltsRewrite_asUses = 0; f_AltsRewrite_asNonTail = false }))
  | Core.C_List__x58__x58_ (dtb__640, dtb__641) -> (match (((v_answerGo (fuel - 1)) k) (dtb__640).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__642) -> (match (((v_answerAlts (fuel - 1)) k) dtb__641) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__643) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltsRewrite_asItems = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__640).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__640).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__642).f_ClauseRewrite_crBody }, (dtb__643).f_AltsRewrite_asItems)); f_AltsRewrite_asUses = ((v_maxUses (dtb__642).f_ClauseRewrite_crUses) (dtb__643).f_AltsRewrite_asUses); f_AltsRewrite_asNonTail = (if (dtb__642).f_ClauseRewrite_crNonTail then true else (dtb__643).f_AltsRewrite_asNonTail) }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))
# 998 "Vuna/Target/Native/DirectEffect.vuna"
and v_answerAltM = (fun (fuel : int) (k : Vuna_dIr_dModel.t_IrBinder) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then B_dData_dMaybe.C_Maybe_Nothing else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = B_dData_dMaybe.C_Maybe_Nothing; f_AltRewrite_atUses = 0; f_AltRewrite_atNonTail = false }))
  | B_dData_dMaybe.C_Maybe_Just (dtb__644) -> (match (((v_answerGo (fuel - 1)) k) (dtb__644).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__645) -> (B_dData_dMaybe.C_Maybe_Just ({ f_AltRewrite_atAlt = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__644).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__644).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (dtb__645).f_ClauseRewrite_crBody })); f_AltRewrite_atUses = (dtb__645).f_ClauseRewrite_crUses; f_AltRewrite_atNonTail = (dtb__645).f_ClauseRewrite_crNonTail }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)))

# 888 "Vuna/Target/Native/DirectEffect.vuna"
let v_transformAnswerClause = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) (rt : Vuna_dIr_dModel.t_IrTy B_dData_dMaybe.t_Maybe) (k : Vuna_dIr_dModel.t_IrBinder) (body : Vuna_dIr_dModel.t_Ir) -> (let body1 = ((v_betaReduceAll (64 + (8 * (Vuna_dIr_dModel.v_irSize body)))) body) in (match (((v_answerGo (64 + (8 * (Vuna_dIr_dModel.v_irSize body1)))) k) body1) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__646) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (bs, rt, (dtb__646).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = true; f_ClauseInfo_ciInline = false }))
  | _ -> failwith "DT: impossible branch"
)))

# 866 "Vuna/Target/Native/DirectEffect.vuna"
let v_transformClause = (fun (isAns : bool) (opH0 : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH0) with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__647, dtb__648, dtb__649) -> (let nd_uscrut5 = (v_runtimeBindersOf dtb__647) in (match nd_uscrut5 with
  | Core.C_List__x58__x58_ (dtb__650, dtb__651) -> (match dtb__651 with
  | Core.C_List__x58__x58_ (dtb__652, dtb__653) -> (match dtb__653 with
  | Core.C_List_Nil -> (if (Core.v_not (v_isFunBinder dtb__652)) then B_dData_dMaybe.C_Maybe_Nothing else (if (if isAns then true else (v_isAnswerTy dtb__648)) then ((((v_transformAnswerClause dtb__647) dtb__648) dtb__652) dtb__649) else (match ((((v_clauseGo (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__649)))) true) dtb__652) dtb__649) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__654) -> (if ((dtb__654).f_ClauseRewrite_crUses = 0) then (if (v_isAbortResult dtb__648) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__647, dtb__648, (dtb__654).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false; f_ClauseInfo_ciInline = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (if (dtb__654).f_ClauseRewrite_crNonTail then (if (v_isAbortResult dtb__648) then (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__647, dtb__648, (dtb__654).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false; f_ClauseInfo_ciInline = false })) else B_dData_dMaybe.C_Maybe_Nothing) else (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__647, dtb__648, (dtb__654).f_ClauseRewrite_crBody)); f_ClauseInfo_ciAnswer = false; f_ClauseInfo_ciInline = (v_inlineClause dtb__654) }))))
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

# 203 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_collectClauseClonesGo = (fun (mc0 : string Core.t_List) (mc1 : string Core.t_List) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) (mc3 : t_ClauseClone Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__655, dtb__656) -> (match ((v_findDefByName dtb__655) mc2) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__656) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__657) -> (match (Vuna_dIr_dModel.v_irDefBody dtb__657) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__656) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__658) -> (match ((v_transformClause (v_defIsAnswer dtb__657)) dtb__658) with
  | B_dData_dMaybe.C_Maybe_Nothing -> ((((v_collectClauseClonesGo dtb__656) mc1) mc2) mc3)
  | B_dData_dMaybe.C_Maybe_Just (dtb__659) -> (let name = ((v_cloneNameOf dtb__655) mc1) in (let clone = (Vuna_dIr_dModel.C_IrDef_IrDef (name, (Vuna_dIr_dModel.v_irDefArity dtb__657), (Vuna_dIr_dModel.v_irDefDeps dtb__657), (Vuna_dIr_dModel.v_irDefTy dtb__657), (dtb__659).f_ClauseInfo_ciBody, (Vuna_dIr_dModel.v_irDefRecValueOk dtb__657), (Vuna_dIr_dModel.v_irDefInitGuard dtb__657), (Vuna_dIr_dModel.v_irDefSpan dtb__657))) in ((((v_collectClauseClonesGo dtb__656) (Core.C_List__x58__x58_ (name, mc1))) mc2) (Core.C_List__x58__x58_ ({ f_ClauseClone_ccFrom = dtb__655; f_ClauseClone_ccDef = clone; f_ClauseClone_ccAnswer = (dtb__659).f_ClauseInfo_ciAnswer; f_ClauseClone_ccInline = (dtb__659).f_ClauseInfo_ciInline }, mc3)))))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> mc3
  | _ -> failwith "DT: impossible branch"
))

# 195 "Vuna/Target/Native/DirectEffect.vuna"
let v_collectClauseClones = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let globals = (v_dedupeNames ((B_dData_dList.v_concatMap v_clauseGlobalsOfDef) defs)) in (let used = ((B_dData_dList.v_map Vuna_dIr_dModel.v_irDefName) defs) in ((((v_collectClauseClonesGo globals) used) defs) Core.C_List_Nil))))

# 244 "Vuna/Target/Native/DirectEffect.vuna"
let v_expandOpH = (fun (clones : t_ClauseClone Core.t_List) (opH0 : Vuna_dIr_dModel.t_Ir) -> (match (v_stripClauseWrap opH0) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__660) -> (match ((v_lookupClone clones) dtb__660) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__661) -> (B_dData_dMaybe.C_Maybe_Just ({ f_ClauseInfo_ciBody = (Vuna_dIr_dModel.C_Ir_IrGlobal ((Vuna_dIr_dModel.v_irDefName (v_cloneDefOf dtb__661)))); f_ClauseInfo_ciAnswer = (v_cloneAnswerOf dtb__661); f_ClauseInfo_ciInline = (v_cloneInlineOf dtb__661) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
)
  | _ -> ((v_transformClause false) opH0)
))

# 670 "Vuna/Target/Native/DirectEffect.vuna"
let v_expandHandlerCall = (fun (clones : t_ClauseClone Core.t_List) (name : string) (args : Vuna_dIr_dModel.t_Ir Core.t_List) (next : int) -> (if (Core.v_not (v_isExpandableCombinator name)) then B_dData_dMaybe.C_Maybe_Nothing else (if ((B_dData_dList.v_length args) <> 7) then B_dData_dMaybe.C_Maybe_Nothing else (match ((v_nthIr (v_opHIndex name)) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__662) -> (match ((v_expandOpH clones) dtb__662) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__663) -> (match ((v_argIdsOf name) args) with
  | B_dData_dMaybe.C_Maybe_Nothing -> B_dData_dMaybe.C_Maybe_Nothing
  | B_dData_dMaybe.C_Maybe_Just (dtb__664) -> (B_dData_dMaybe.C_Maybe_Just (((((((((v_buildHandleFor (dtb__663).f_ClauseInfo_ciAnswer) (dtb__663).f_ClauseInfo_ciInline) (dtb__664).f_HandlerArgs_haKeyId) (dtb__664).f_HandlerArgs_haNameId) (dtb__664).f_HandlerArgs_haRet) (dtb__663).f_ClauseInfo_ciBody) (dtb__664).f_HandlerArgs_haComp) next)))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))))

# 1418 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteExpr = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (e : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = e in (match nd_uscrut4 with
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__665) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__666) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__667) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__668) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__669) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__670) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__671) -> { B_dData_dTuple.f_Tuple2_t2_u0 = e; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__672, dtb__673) -> (match dtb__672 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__674) -> (match dtb__674 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__673) with
  | dtb__675 -> (let nd_uscrut9 = (B_dData_dTuple_dOps.v_firstOf dtb__675) in (match nd_uscrut9 with
  | Core.C_List__x58__x58_ (dtb__676, dtb__677) -> (match dtb__677 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__676, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__675))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf)), (B_dData_dTuple_dOps.v_firstOf dtb__675))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__675) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__673) with
  | dtb__678 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__672, (B_dData_dTuple_dOps.v_firstOf dtb__678))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__678) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__673) with
  | dtb__679 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__672, (B_dData_dTuple_dOps.v_firstOf dtb__679))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__679) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__680, dtb__681, dtb__682, dtb__683, dtb__684) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__684) with
  | dtb__685 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__680, dtb__681, dtb__682, dtb__683, (B_dData_dTuple_dOps.v_firstOf dtb__685))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__685) }
)
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__686) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__686) with
  | dtb__687 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrConcatMany ((B_dData_dTuple_dOps.v_firstOf dtb__687))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__687) }
)
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__688, dtb__689, dtb__690, dtb__691, dtb__692) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__688) with
  | dtb__693 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__693)) dtb__690) with
  | dtb__694 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__694)) dtb__691) with
  | dtb__695 -> (match ((((v_rewriteAltM clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__695)) dtb__692) with
  | dtb__696 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrNatCase ((B_dData_dTuple_dOps.v_firstOf dtb__693), dtb__689, (B_dData_dTuple_dOps.v_firstOf dtb__694), (B_dData_dTuple_dOps.v_firstOf dtb__695), (B_dData_dTuple_dOps.v_firstOf dtb__696))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__696) }
)
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__697, dtb__698, dtb__699, dtb__700) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__699) with
  | dtb__701 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__701)) dtb__700) with
  | dtb__702 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCase (dtb__697, dtb__698, (B_dData_dTuple_dOps.v_firstOf dtb__701), (B_dData_dTuple_dOps.v_firstOf dtb__702))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__702) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__703, dtb__704, dtb__705) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__703) with
  | dtb__706 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__706)) dtb__704) with
  | dtb__707 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__707)) dtb__705) with
  | dtb__708 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrIf ((B_dData_dTuple_dOps.v_firstOf dtb__706), (B_dData_dTuple_dOps.v_firstOf dtb__707), (B_dData_dTuple_dOps.v_firstOf dtb__708))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__708) }
)
)
)
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__709) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__709) with
  | dtb__710 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrTail ((B_dData_dTuple_dOps.v_firstOf dtb__710))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__710) }
)
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__711, dtb__712, dtb__713) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__713) with
  | dtb__714 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLam (dtb__711, dtb__712, (B_dData_dTuple_dOps.v_firstOf dtb__714))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__714) }
)
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__715, dtb__716, dtb__717) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__716) with
  | dtb__718 -> (match ((((v_rewriteExpr clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__718)) dtb__717) with
  | dtb__719 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrLet (dtb__715, (B_dData_dTuple_dOps.v_firstOf dtb__718), (B_dData_dTuple_dOps.v_firstOf dtb__719))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__719) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__720, dtb__721, dtb__722) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__722) with
  | dtb__723 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCast (dtb__720, dtb__721, (B_dData_dTuple_dOps.v_firstOf dtb__723))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__723) }
)
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__724, dtb__725, dtb__726, dtb__727) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__724) with
  | dtb__728 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__728)) dtb__726) with
  | dtb__729 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRecUpd ((B_dData_dTuple_dOps.v_firstOf dtb__728), dtb__725, (B_dData_dTuple_dOps.v_firstOf dtb__729), dtb__727)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__729) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__730, dtb__731, dtb__732, dtb__733) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__730) with
  | dtb__734 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrProj ((B_dData_dTuple_dOps.v_firstOf dtb__734), dtb__731, dtb__732, dtb__733)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__734) }
)
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__735, dtb__736, dtb__737, dtb__738) -> (match ((((v_rewriteList clones) (fuel - 1)) next) dtb__738) with
  | dtb__739 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrCtor (dtb__735, dtb__736, dtb__737, (B_dData_dTuple_dOps.v_firstOf dtb__739))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__739) }
)
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__740, dtb__741, dtb__742) -> (let p = (Vuna_dIr_dAnalysis.v_flattenApp e) in (let head = (B_dData_dTuple_dOps.v_firstOf p) in (let args0 = (B_dData_dTuple_dOps.v_secondOf p) in (let nd_uscrut11 = head in (match nd_uscrut11 with
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__743) -> (match dtb__743 with
  | Vuna_dIr_dSym.C_IrRtSym_RtC (dtb__744) -> (match dtb__744 with
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__745 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__745) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__746, dtb__747) -> (match dtb__747 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDSelf)), (Core.C_List__x58__x58_ (dtb__746, Core.C_List_Nil)))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__745) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__745)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__745) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectSelf))))) (B_dData_dTuple_dOps.v_firstOf dtb__745)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__745) }
))
)
  | Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__748 -> (let nd_uscrut15 = (B_dData_dTuple_dOps.v_firstOf dtb__748) in (match nd_uscrut15 with
  | Core.C_List__x58__x58_ (dtb__749, dtb__750) -> (match dtb__750 with
  | Core.C_List__x58__x58_ (dtb__751, dtb__752) -> (match dtb__752 with
  | Core.C_List__x58__x58_ (dtb__753, dtb__754) -> (match dtb__754 with
  | Core.C_List__x58__x58_ (dtb__755, dtb__756) -> (match dtb__756 with
  | Core.C_List__x58__x58_ (dtb__757, dtb__758) -> (match dtb__758 with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_Ir_IrRtApp ((Vuna_dIr_dSym.C_IrRtSym_RtM (Vuna_dIr_dSym.C_IrRtMachineSym_RtIrDPerform)), (Core.C_List__x58__x58_ (dtb__753, (Core.C_List__x58__x58_ (dtb__755, (Core.C_List__x58__x58_ (dtb__757, Core.C_List_Nil)))))))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrRt ((Vuna_dIr_dSym.C_IrRtSym_RtC (Base_dRuntimeSym.C_IrRtContractSym_RtEffectPerformId))))) (B_dData_dTuple_dOps.v_firstOf dtb__748)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__748) }
))
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__759 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__759)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__759) }
)
)
  | _ -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__760 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr head) (B_dData_dTuple_dOps.v_firstOf dtb__760)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__760) }
)
)
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__761) -> (match ((((v_rewriteList clones) (fuel - 1)) next) args0) with
  | dtb__762 -> (match ((((v_expandHandlerCall clones) dtb__761) (B_dData_dTuple_dOps.v_firstOf dtb__762)) (B_dData_dTuple_dOps.v_secondOf dtb__762)) with
  | B_dData_dMaybe.C_Maybe_Just (dtb__763) -> dtb__763
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__761))) (B_dData_dTuple_dOps.v_firstOf dtb__762)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__762) }
  | _ -> failwith "DT: impossible branch"
)
)
  | _ -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) head) with
  | dtb__764 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__764)) args0) with
  | dtb__765 -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((Vuna_dIr_dSynthetic.v_applyAllIr (B_dData_dTuple_dOps.v_firstOf dtb__764)) (B_dData_dTuple_dOps.v_firstOf dtb__765)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__765) }
)
)
)))))
  | _ -> failwith "DT: impossible branch"
))))
# 1528 "Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteList = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (xs : Vuna_dIr_dModel.t_Ir Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = xs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match xs with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__766, dtb__767) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__766) with
  | dtb__768 -> (match ((((v_rewriteList clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__768)) dtb__767) with
  | dtb__769 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf dtb__768), (B_dData_dTuple_dOps.v_firstOf dtb__769))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__769) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1542 "Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteFields = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (fs : (string, Vuna_dIr_dModel.t_Ir) B_dData_dTuple.t_Tuple2 Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = fs; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (let nd_uscrut4 = fs in (match nd_uscrut4 with
  | Core.C_List__x58__x58_ (dtb__770, dtb__771) -> (match dtb__770 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__772; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__773 } -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) dtb__773) with
  | dtb__774 -> (match ((((v_rewriteFields clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__774)) dtb__771) with
  | dtb__775 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__772; B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_firstOf dtb__774) }, (B_dData_dTuple_dOps.v_firstOf dtb__775))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__775) }
)
)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | _ -> failwith "DT: impossible branch"
))))
# 1556 "Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAlts = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (alts : Vuna_dIr_dModel.t_IrAlt Core.t_List) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = alts; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match alts with
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | Core.C_List__x58__x58_ (dtb__776, dtb__777) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__776).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__778 -> (match ((((v_rewriteAlts clones) (fuel - 1)) (B_dData_dTuple_dOps.v_secondOf dtb__778)) dtb__777) with
  | dtb__779 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__776).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__776).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__778) }, (B_dData_dTuple_dOps.v_firstOf dtb__779))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__779) }
)
)
  | _ -> failwith "DT: impossible branch"
)))
# 1570 "Vuna/Target/Native/DirectEffect.vuna"
and v_rewriteAltM = (fun (clones : t_ClauseClone Core.t_List) (fuel : int) (next : int) (m : Vuna_dIr_dModel.t_IrAlt B_dData_dMaybe.t_Maybe) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = m; B_dData_dTuple.f_Tuple2_t2_u1 = next } else (match m with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple2_t2_u0 = B_dData_dMaybe.C_Maybe_Nothing; B_dData_dTuple.f_Tuple2_t2_u1 = next }
  | B_dData_dMaybe.C_Maybe_Just (dtb__780) -> (match ((((v_rewriteExpr clones) (fuel - 1)) next) (dtb__780).Vuna_dIr_dModel.f_IrAlt_irAltBody) with
  | dtb__781 -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dMaybe.C_Maybe_Just ({ Vuna_dIr_dModel.f_IrAlt_irAltCtor = (dtb__780).Vuna_dIr_dModel.f_IrAlt_irAltCtor; Vuna_dIr_dModel.f_IrAlt_irAltBinders = (dtb__780).Vuna_dIr_dModel.f_IrAlt_irAltBinders; Vuna_dIr_dModel.f_IrAlt_irAltBody = (B_dData_dTuple_dOps.v_firstOf dtb__781) })); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf dtb__781) }
)
  | _ -> failwith "DT: impossible branch"
)))

# 1411 "Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDef = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef) -> (match mc2 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__782, dtb__783, dtb__784, dtb__785, dtb__786, dtb__787, dtb__788, dtb__789) -> (let p = ((((v_rewriteExpr mc0) (64 + (8 * (Vuna_dIr_dModel.v_irSize dtb__786)))) mc1) dtb__786) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Vuna_dIr_dModel.C_IrDef_IrDef (dtb__782, dtb__783, dtb__784, dtb__785, (B_dData_dTuple_dOps.v_firstOf p), dtb__787, dtb__788, dtb__789)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf p) })
  | _ -> failwith "DT: impossible branch"
))

# 1402 "Vuna/Target/Native/DirectEffect.vuna"
let rec v_rewriteDefsGo = (fun (mc0 : t_ClauseClone Core.t_List) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__790, dtb__791) -> (let p = (((v_rewriteDef mc0) mc1) dtb__790) in (let q = (((v_rewriteDefsGo mc0) (B_dData_dTuple_dOps.v_secondOf p)) dtb__791) in { B_dData_dTuple.f_Tuple2_t2_u0 = (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), (B_dData_dTuple_dOps.v_firstOf q))); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf q) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }
  | _ -> failwith "DT: impossible branch"
))

# 1398 "Vuna/Target/Native/DirectEffect.vuna"
let v_rewriteDefs = (fun (clones : t_ClauseClone Core.t_List) (ds : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (B_dData_dTuple_dOps.v_firstOf (((v_rewriteDefsGo clones) 0) ds)))

# 604 "Vuna/Target/Native/DirectEffect.vuna"
let v_lowerFromSeeds = (fun (seeds : string Core.t_List) (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let inlined = ((v_inlineWrappers 16) defs) in (let clonePairs = (v_collectClauseClones inlined) in (let rewritten = ((v_rewriteDefs clonePairs) inlined) in (let withClones = ((B_dData_dList.v_append rewritten) ((B_dData_dList.v_map v_cloneDefOf) clonePairs)) in (let reach1 = ((((Vuna_dIr_dAnalysis.v_reachableDefsByRefs (fun (_u : string) -> false)) 0) seeds) withClones) in (if (v_anyDefResidual reach1) then B_dData_dMaybe.C_Maybe_Nothing else (B_dData_dMaybe.C_Maybe_Just (reach1)))))))))

# 171 "Vuna/Target/Native/DirectEffect.vuna"
let v_ccFrom = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__792; f_ClauseClone_ccDef = dtb__793; f_ClauseClone_ccAnswer = dtb__794; f_ClauseClone_ccInline = dtb__795 } -> dtb__792
  | _ -> failwith "DT: impossible branch"
))

# 172 "Vuna/Target/Native/DirectEffect.vuna"
let v_ccDef = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__796; f_ClauseClone_ccDef = dtb__797; f_ClauseClone_ccAnswer = dtb__798; f_ClauseClone_ccInline = dtb__799 } -> dtb__797
  | _ -> failwith "DT: impossible branch"
))

# 173 "Vuna/Target/Native/DirectEffect.vuna"
let v_ccAnswer = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__800; f_ClauseClone_ccDef = dtb__801; f_ClauseClone_ccAnswer = dtb__802; f_ClauseClone_ccInline = dtb__803 } -> dtb__802
  | _ -> failwith "DT: impossible branch"
))

# 174 "Vuna/Target/Native/DirectEffect.vuna"
let v_ccInline = (fun (p : t_ClauseClone) -> (match p with
  | { f_ClauseClone_ccFrom = dtb__804; f_ClauseClone_ccDef = dtb__805; f_ClauseClone_ccAnswer = dtb__806; f_ClauseClone_ccInline = dtb__807 } -> dtb__807
  | _ -> failwith "DT: impossible branch"
))

# 263 "Vuna/Target/Native/DirectEffect.vuna"
let v_wrBinders = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__808; f_Wrapper_wrBody = dtb__809 } -> dtb__808
  | _ -> failwith "DT: impossible branch"
))

# 264 "Vuna/Target/Native/DirectEffect.vuna"
let v_wrBody = (fun (p : t_Wrapper) -> (match p with
  | { f_Wrapper_wrBinders = dtb__810; f_Wrapper_wrBody = dtb__811 } -> dtb__811
  | _ -> failwith "DT: impossible branch"
))

# 692 "Vuna/Target/Native/DirectEffect.vuna"
let v_haKeyId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__812; f_HandlerArgs_haNameId = dtb__813; f_HandlerArgs_haRet = dtb__814; f_HandlerArgs_haComp = dtb__815 } -> dtb__812
  | _ -> failwith "DT: impossible branch"
))

# 693 "Vuna/Target/Native/DirectEffect.vuna"
let v_haNameId = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__816; f_HandlerArgs_haNameId = dtb__817; f_HandlerArgs_haRet = dtb__818; f_HandlerArgs_haComp = dtb__819 } -> dtb__817
  | _ -> failwith "DT: impossible branch"
))

# 694 "Vuna/Target/Native/DirectEffect.vuna"
let v_haRet = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__820; f_HandlerArgs_haNameId = dtb__821; f_HandlerArgs_haRet = dtb__822; f_HandlerArgs_haComp = dtb__823 } -> dtb__822
  | _ -> failwith "DT: impossible branch"
))

# 695 "Vuna/Target/Native/DirectEffect.vuna"
let v_haComp = (fun (p : t_HandlerArgs) -> (match p with
  | { f_HandlerArgs_haKeyId = dtb__824; f_HandlerArgs_haNameId = dtb__825; f_HandlerArgs_haRet = dtb__826; f_HandlerArgs_haComp = dtb__827 } -> dtb__827
  | _ -> failwith "DT: impossible branch"
))

# 784 "Vuna/Target/Native/DirectEffect.vuna"
let v_ciBody = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__828; f_ClauseInfo_ciAnswer = dtb__829; f_ClauseInfo_ciInline = dtb__830 } -> dtb__828
  | _ -> failwith "DT: impossible branch"
))

# 785 "Vuna/Target/Native/DirectEffect.vuna"
let v_ciAnswer = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__831; f_ClauseInfo_ciAnswer = dtb__832; f_ClauseInfo_ciInline = dtb__833 } -> dtb__832
  | _ -> failwith "DT: impossible branch"
))

# 786 "Vuna/Target/Native/DirectEffect.vuna"
let v_ciInline = (fun (p : t_ClauseInfo) -> (match p with
  | { f_ClauseInfo_ciBody = dtb__834; f_ClauseInfo_ciAnswer = dtb__835; f_ClauseInfo_ciInline = dtb__836 } -> dtb__836
  | _ -> failwith "DT: impossible branch"
))

# 1135 "Vuna/Target/Native/DirectEffect.vuna"
let v_crBody = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__837; f_ClauseRewrite_crUses = dtb__838; f_ClauseRewrite_crNonTail = dtb__839 } -> dtb__837
  | _ -> failwith "DT: impossible branch"
))

# 1136 "Vuna/Target/Native/DirectEffect.vuna"
let v_crUses = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__840; f_ClauseRewrite_crUses = dtb__841; f_ClauseRewrite_crNonTail = dtb__842 } -> dtb__841
  | _ -> failwith "DT: impossible branch"
))

# 1137 "Vuna/Target/Native/DirectEffect.vuna"
let v_crNonTail = (fun (p : t_ClauseRewrite) -> (match p with
  | { f_ClauseRewrite_crBody = dtb__843; f_ClauseRewrite_crUses = dtb__844; f_ClauseRewrite_crNonTail = dtb__845 } -> dtb__845
  | _ -> failwith "DT: impossible branch"
))

# 1141 "Vuna/Target/Native/DirectEffect.vuna"
let v_lrItems = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__846; f_ListRewrite_lrUses = dtb__847; f_ListRewrite_lrNonTail = dtb__848 } -> dtb__846
  | _ -> failwith "DT: impossible branch"
))

# 1142 "Vuna/Target/Native/DirectEffect.vuna"
let v_lrUses = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__849; f_ListRewrite_lrUses = dtb__850; f_ListRewrite_lrNonTail = dtb__851 } -> dtb__850
  | _ -> failwith "DT: impossible branch"
))

# 1143 "Vuna/Target/Native/DirectEffect.vuna"
let v_lrNonTail = (fun (p : t_ListRewrite) -> (match p with
  | { f_ListRewrite_lrItems = dtb__852; f_ListRewrite_lrUses = dtb__853; f_ListRewrite_lrNonTail = dtb__854 } -> dtb__854
  | _ -> failwith "DT: impossible branch"
))

# 1147 "Vuna/Target/Native/DirectEffect.vuna"
let v_frItems = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__855; f_FieldsRewrite_frUses = dtb__856; f_FieldsRewrite_frNonTail = dtb__857 } -> dtb__855
  | _ -> failwith "DT: impossible branch"
))

# 1148 "Vuna/Target/Native/DirectEffect.vuna"
let v_frUses = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__858; f_FieldsRewrite_frUses = dtb__859; f_FieldsRewrite_frNonTail = dtb__860 } -> dtb__859
  | _ -> failwith "DT: impossible branch"
))

# 1149 "Vuna/Target/Native/DirectEffect.vuna"
let v_frNonTail = (fun (p : t_FieldsRewrite) -> (match p with
  | { f_FieldsRewrite_frItems = dtb__861; f_FieldsRewrite_frUses = dtb__862; f_FieldsRewrite_frNonTail = dtb__863 } -> dtb__863
  | _ -> failwith "DT: impossible branch"
))

# 1153 "Vuna/Target/Native/DirectEffect.vuna"
let v_asItems = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__864; f_AltsRewrite_asUses = dtb__865; f_AltsRewrite_asNonTail = dtb__866 } -> dtb__864
  | _ -> failwith "DT: impossible branch"
))

# 1154 "Vuna/Target/Native/DirectEffect.vuna"
let v_asUses = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__867; f_AltsRewrite_asUses = dtb__868; f_AltsRewrite_asNonTail = dtb__869 } -> dtb__868
  | _ -> failwith "DT: impossible branch"
))

# 1155 "Vuna/Target/Native/DirectEffect.vuna"
let v_asNonTail = (fun (p : t_AltsRewrite) -> (match p with
  | { f_AltsRewrite_asItems = dtb__870; f_AltsRewrite_asUses = dtb__871; f_AltsRewrite_asNonTail = dtb__872 } -> dtb__872
  | _ -> failwith "DT: impossible branch"
))

# 1159 "Vuna/Target/Native/DirectEffect.vuna"
let v_atAlt = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__873; f_AltRewrite_atUses = dtb__874; f_AltRewrite_atNonTail = dtb__875 } -> dtb__873
  | _ -> failwith "DT: impossible branch"
))

# 1160 "Vuna/Target/Native/DirectEffect.vuna"
let v_atUses = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__876; f_AltRewrite_atUses = dtb__877; f_AltRewrite_atNonTail = dtb__878 } -> dtb__877
  | _ -> failwith "DT: impossible branch"
))

# 1161 "Vuna/Target/Native/DirectEffect.vuna"
let v_atNonTail = (fun (p : t_AltRewrite) -> (match p with
  | { f_AltRewrite_atAlt = dtb__879; f_AltRewrite_atUses = dtb__880; f_AltRewrite_atNonTail = dtb__881 } -> dtb__881
  | _ -> failwith "DT: impossible branch"
))

open Vuna_runtime
# 27 "app/Vuna/Target/Native/Params.vuna"
let rec v_flattenCall = (fun (mc0 : Vuna_dIr_dModel.t_Ir) -> (match mc0 with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__0, dtb__1, dtb__2) -> (let p = (v_flattenCall dtb__1) in { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf p); B_dData_dTuple.f_Tuple2_t2_u1 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_secondOf p)) (Core.C_List__x58__x58_ (dtb__2, Core.C_List_Nil))) })
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
))

# 34 "app/Vuna/Target/Native/Params.vuna"
let rec v_scanCalls = (fun (fuel : int) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = true } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__3, dtb__4, dtb__5) -> (let flat = (v_flattenCall ir) in (let args = (B_dData_dTuple_dOps.v_secondOf flat) in (let inner = ((v_scanList (fuel - 1)) args) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__6) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__6; B_dData_dTuple.f_Tuple2_t2_u1 = args }, Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf inner)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf inner) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = true }
))))
  | _ -> ((v_scanList (fuel - 1)) (Vuna_dIr_dModel.v_irChildren ir))
)))
# 50 "app/Vuna/Target/Native/Params.vuna"
and v_scanList = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__7, dtb__8) -> (let p = ((v_scanCalls (mc0 - 1)) dtb__7) in (let q = ((v_scanList (mc0 - 1)) dtb__8) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 58 "app/Vuna/Target/Native/Params.vuna"
let rec v_scanBodies = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__9, dtb__10) -> (match dtb__9 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__11) -> (let p = ((v_scanCalls (mc0 - 1)) dtb__11) in (let q = ((v_scanBodies (mc0 - 1)) dtb__10) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> ((v_scanBodies (mc0 - 1)) dtb__10)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 77 "app/Vuna/Target/Native/Params.vuna"
let v_fuelOfDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__12, dtb__13, dtb__14, dtb__15, dtb__16, dtb__17, dtb__18, dtb__19) -> ((Vuna_dIr_dModel.v_irSize dtb__16) + 1)
  | _ -> failwith "DT: impossible branch"
))

# 70 "app/Vuna/Target/Native/Params.vuna"
let rec v_defsFuel = (fun (mc0 : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__20, dtb__21) -> (let n = (v_fuelOfDef dtb__20) in (if (n > 1000000) then 1000000 else (n + (v_defsFuel dtb__21))))
  | Core.C_List_Nil -> 1
  | _ -> failwith "DT: impossible branch"
))

# 80 "app/Vuna/Target/Native/Params.vuna"
let v_bodyOfDef = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__22, dtb__23, dtb__24, dtb__25, dtb__26, dtb__27, dtb__28, dtb__29) -> (B_dData_dMaybe.C_Maybe_Just (dtb__26))
  | _ -> failwith "DT: impossible branch"
))

# 67 "app/Vuna/Target/Native/Params.vuna"
let v_scanDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> ((v_scanBodies (v_defsFuel defs)) ((B_dData_dList.v_map v_bodyOfDef) defs)))

# 98 "app/Vuna/Target/Native/Params.vuna"
let rec v_walkIr = (fun (fuel : int) (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (ir : Vuna_dIr_dModel.t_Ir) -> (if (fuel <= 0) then { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = true } else (match ir with
  | Vuna_dIr_dModel.C_Ir_IrApp (dtb__30, dtb__31, dtb__32) -> (let flat = (v_flattenCall ir) in (let args = (B_dData_dTuple_dOps.v_secondOf flat) in (let ranges = ((B_dData_dList.v_map (Vuna_dTarget_dNative_dRange.v_rangeOf env)) args) in (let inner = (((v_walkList (fuel - 1)) env) args) in (match (B_dData_dTuple_dOps.v_firstOf flat) with
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__33) -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__33; B_dData_dTuple.f_Tuple2_t2_u1 = ranges }, Core.C_List_Nil))) (B_dData_dTuple_dOps.v_firstOf inner)); B_dData_dTuple.f_Tuple2_t2_u1 = (B_dData_dTuple_dOps.v_secondOf inner) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dTuple_dOps.v_firstOf inner); B_dData_dTuple.f_Tuple2_t2_u1 = true }
)))))
  | Vuna_dIr_dModel.C_Ir_IrIf (dtb__34, dtb__35, dtb__36) -> (let pc = (((v_walkIr (fuel - 1)) env) dtb__34) in (let pt = (((v_walkIr (fuel - 1)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsThen env) dtb__34)) env)) dtb__35) in (let pe = (((v_walkIr (fuel - 1)) ((B_dData_dList.v_append ((Vuna_dTarget_dNative_dRange.v_factsElse env) dtb__34)) env)) dtb__36) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pc)) ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf pt)) (B_dData_dTuple_dOps.v_firstOf pe))); B_dData_dTuple.f_Tuple2_t2_u1 = (if (if (B_dData_dTuple_dOps.v_secondOf pc) then true else (B_dData_dTuple_dOps.v_secondOf pt)) then true else (B_dData_dTuple_dOps.v_secondOf pe)) })))
  | Vuna_dIr_dModel.C_Ir_IrVar (dtb__37) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrGlobal (dtb__38) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrCtor (dtb__39, dtb__40, dtb__41, dtb__42) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrProj (dtb__43, dtb__44, dtb__45, dtb__46) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrRecUpd (dtb__47, dtb__48, dtb__49, dtb__50) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrRt (dtb__51) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrRtApp (dtb__52, dtb__53) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrCast (dtb__54, dtb__55, dtb__56) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__57) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrStr (dtb__58) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrBool (dtb__59) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrFloatLit (dtb__60) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrLet (dtb__61, dtb__62, dtb__63) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__64, dtb__65, dtb__66) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrTail (dtb__67) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrCase (dtb__68, dtb__69, dtb__70, dtb__71) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrNatCase (dtb__72, dtb__73, dtb__74, dtb__75, dtb__76) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrConcatMany (dtb__77) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | Vuna_dIr_dModel.C_Ir_IrEffThunk (dtb__78, dtb__79, dtb__80, dtb__81, dtb__82) -> (((v_walkList (fuel - 1)) env) (Vuna_dIr_dModel.v_irChildren ir))
  | _ -> failwith "DT: impossible branch"
)))
# 139 "app/Vuna/Target/Native/Params.vuna"
and v_walkList = (fun (mc0 : int) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc2 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__83, dtb__84) -> (let p = (((v_walkIr (mc0 - 1)) mc1) dtb__83) in (let q = (((v_walkList (mc0 - 1)) mc1) dtb__84) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 86 "app/Vuna/Target/Native/Params.vuna"
let rec v_walkBodies = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe Core.t_List) (mc2 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__85, dtb__86) -> (match dtb__85 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__87) -> (let p = (((v_walkIr (mc0 - 1)) mc2) dtb__87) in (let q = (((v_walkBodies (mc0 - 1)) dtb__86) mc2) in { B_dData_dTuple.f_Tuple2_t2_u0 = ((B_dData_dList.v_append (B_dData_dTuple_dOps.v_firstOf p)) (B_dData_dTuple_dOps.v_firstOf q)); B_dData_dTuple.f_Tuple2_t2_u1 = (if (B_dData_dTuple_dOps.v_secondOf p) then true else (B_dData_dTuple_dOps.v_secondOf q)) }))
  | B_dData_dMaybe.C_Maybe_Nothing -> (((v_walkBodies (mc0 - 1)) dtb__86) mc2)
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> { B_dData_dTuple.f_Tuple2_t2_u0 = Core.C_List_Nil; B_dData_dTuple.f_Tuple2_t2_u1 = false }
  | _ -> failwith "DT: impossible branch"
))

# 95 "app/Vuna/Target/Native/Params.vuna"
let v_walkDefs = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (env : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (((v_walkBodies (v_defsFuel defs)) ((B_dData_dList.v_map v_bodyOfDef) defs)) env))

# 150 "app/Vuna/Target/Native/Params.vuna"
let v_isIntParam = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (if (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased then false else (let nd_uscrut1 = (b).Vuna_dIr_dModel.f_IrBinder_irBinderTy in (match nd_uscrut1 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__88) -> (match dtb__88 with
  | Vuna_dIr_dModel.C_IrTy_IrTyInt -> true
  | _ -> false
)
  | _ -> false
))))

# 159 "app/Vuna/Target/Native/Params.vuna"
let v_isRuntime = (fun (b : Vuna_dIr_dModel.t_IrBinder) -> (Core.v_not (b).Vuna_dIr_dModel.f_IrBinder_irBinderErased))

# 162 "app/Vuna/Target/Native/Params.vuna"
let v_runtimeParams = (fun (bs : Vuna_dIr_dModel.t_IrBinder Core.t_List) -> ((B_dData_dList.v_filter v_isRuntime) bs))

# 165 "app/Vuna/Target/Native/Params.vuna"
let v_declOf = (fun (mc0 : Vuna_dIr_dModel.t_IrDef) -> (match mc0 with
  | Vuna_dIr_dModel.C_IrDef_IrDef (dtb__89, dtb__90, dtb__91, dtb__92, dtb__93, dtb__94, dtb__95, dtb__96) -> (match dtb__93 with
  | Vuna_dIr_dModel.C_Ir_IrLam (dtb__97, dtb__98, dtb__99) -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = (v_runtimeParams dtb__97) }
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__89; B_dData_dTuple.f_Tuple2_t2_u1 = Core.C_List_Nil }
)
  | _ -> failwith "DT: impossible branch"
))

# 169 "app/Vuna/Target/Native/Params.vuna"
let v_minI = (fun (a : int) (b : int) -> (if (a <= b) then a else b))

# 172 "app/Vuna/Target/Native/Params.vuna"
let v_maxI = (fun (a : int) (b : int) -> (if (a >= b) then a else b))

# 175 "app/Vuna/Target/Native/Params.vuna"
let v_unionRange = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2) (mc1 : (int, int) B_dData_dTuple.t_Tuple2) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__100; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__101 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__102; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__103 } -> { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_minI dtb__100) dtb__102); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_maxI dtb__101) dtb__103) }
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 178 "app/Vuna/Target/Native/Params.vuna"
let v_loOf = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__104; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__105; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__106 } -> dtb__105
  | _ -> failwith "DT: impossible branch"
))

# 181 "app/Vuna/Target/Native/Params.vuna"
let v_hiOf = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__107; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__108; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__109 } -> dtb__109
  | _ -> failwith "DT: impossible branch"
))

# 184 "app/Vuna/Target/Native/Params.vuna"
let v_mkFact = (fun (id : int) (r : (int, int) B_dData_dTuple.t_Tuple2) -> { B_dData_dTuple.f_Tuple3_t3_u0 = id; B_dData_dTuple.f_Tuple3_t3_u1 = (B_dData_dTuple_dOps.v_firstOf r); B_dData_dTuple.f_Tuple3_t3_u2 = (B_dData_dTuple_dOps.v_secondOf r) })

# 187 "app/Vuna/Target/Native/Params.vuna"
let rec v_lookupFact = (fun (mc0 : int) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__110, dtb__111) -> (match dtb__110 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__112; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__113; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__114 } -> (if (dtb__112 = mc0) then (B_dData_dMaybe.C_Maybe_Just ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__113; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__114 })) else ((v_lookupFact mc0) dtb__111))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 191 "app/Vuna/Target/Native/Params.vuna"
let rec v_nthArg = (fun (mc0 : int) (mc1 : Vuna_dIr_dModel.t_Ir Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__115, dtb__116) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__115)) else ((v_nthArg (mc0 - 1)) dtb__116))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 195 "app/Vuna/Target/Native/Params.vuna"
let rec v_nthRange = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__117, dtb__118) -> (if (mc0 <= 0) then (B_dData_dMaybe.C_Maybe_Just (dtb__117)) else ((v_nthRange (mc0 - 1)) dtb__118))
  | Core.C_List_Nil -> B_dData_dMaybe.C_Maybe_Nothing
  | _ -> failwith "DT: impossible branch"
))

# 199 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_argsAt = (fun (mc0 : string) (mc1 : int) (mc2 : (string, Vuna_dIr_dModel.t_Ir Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__119, dtb__120) -> (match dtb__119 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__121; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__122 } -> (if (dtb__121 = mc0) then (Core.C_List__x58__x58_ (((v_nthArg mc1) dtb__122), (((v_argsAt mc0) mc1) dtb__120))) else (((v_argsAt mc0) mc1) dtb__120))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 205 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_constRanges = (fun (mc0 : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__123, dtb__124) -> (match dtb__123 with
  | B_dData_dMaybe.C_Maybe_Just (dtb__125) -> (match dtb__125 with
  | Vuna_dIr_dModel.C_Ir_IrInt (dtb__126) -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = dtb__126; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__126 }, (v_constRanges dtb__124)))
  | _ -> (v_constRanges dtb__124)
)
  | _ -> (v_constRanges dtb__124)
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 210 "app/Vuna/Target/Native/Params.vuna"
let v_initRange = (fun (xs : Vuna_dIr_dModel.t_Ir B_dData_dMaybe.t_Maybe Core.t_List) -> (match (v_constRanges xs) with
  | Core.C_List_Nil -> Vuna_dTarget_dNative_dRange.v_fullRange
  | Core.C_List__x58__x58_ (dtb__127, dtb__128) -> (((B_dData_dList.v_foldl v_unionRange) dtb__127) dtb__128)
  | _ -> failwith "DT: impossible branch"
))

# 222 "app/Vuna/Target/Native/Params.vuna"
let v_oneRange = (fun (i : int) (rs : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match ((v_nthRange i) rs) with
  | B_dData_dMaybe.C_Maybe_Nothing -> (Core.C_List__x58__x58_ (Vuna_dTarget_dNative_dRange.v_fullRange, Core.C_List_Nil))
  | B_dData_dMaybe.C_Maybe_Just (dtb__129) -> (Core.C_List__x58__x58_ (dtb__129, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 217 "app/Vuna/Target/Native/Params.vuna"
let rec v_rangesOf = (fun (mc0 : string) (mc1 : int) (mc2 : (string, (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__130, dtb__131) -> (match dtb__130 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__132; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__133 } -> (if (dtb__132 = mc0) then ((B_dData_dList.v_append ((v_oneRange mc1) dtb__133)) (((v_rangesOf mc0) mc1) dtb__131)) else (((v_rangesOf mc0) mc1) dtb__131))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 228 "app/Vuna/Target/Native/Params.vuna"
let v_unionAt = (fun (name : string) (i : int) (contribs : (string, (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match (((v_rangesOf name) i) contribs) with
  | Core.C_List_Nil -> Vuna_dTarget_dNative_dRange.v_fullRange
  | Core.C_List__x58__x58_ (dtb__134, dtb__135) -> (((B_dData_dList.v_foldl v_unionRange) dtb__134) dtb__135)
  | _ -> failwith "DT: impossible branch"
))

# 237 "app/Vuna/Target/Native/Params.vuna"
let v_factRounds = 6

# 271 "app/Vuna/Target/Native/Params.vuna"
let v_emptyGroups = (fun (facts : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> ((B_dData_dList.v_map (fun (_ug : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> Core.C_List_Nil)) facts))

# 278 "app/Vuna/Target/Native/Params.vuna"
let rec v_initParams = (fun (mc0 : string) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc3 : (string, Vuna_dIr_dModel.t_Ir Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__136, dtb__137) -> (let tailFacts = ((((v_initParams mc0) (mc1 + 1)) dtb__137) mc3) in (if (v_isIntParam dtb__136) then (Core.C_List__x58__x58_ (((v_mkFact (dtb__136).Vuna_dIr_dModel.f_IrBinder_irBinderId) (v_initRange (((v_argsAt mc0) mc1) mc3))), tailFacts)) else tailFacts))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 274 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_initFacts = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrBinder Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, Vuna_dIr_dModel.t_Ir Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__138, dtb__139) -> (match dtb__138 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__140; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__141 } -> (Core.C_List__x58__x58_ (((((v_initParams dtb__140) 0) dtb__141) mc1), ((v_initFacts dtb__139) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 292 "app/Vuna/Target/Native/Params.vuna"
let rec v_stepParams = (fun (mc0 : string) (mc1 : int) (mc2 : Vuna_dIr_dModel.t_IrBinder Core.t_List) (mc3 : (string, (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__142, dtb__143) -> (let tailFacts = ((((v_stepParams mc0) (mc1 + 1)) dtb__143) mc3) in (if (v_isIntParam dtb__142) then (Core.C_List__x58__x58_ (((v_mkFact (dtb__142).Vuna_dIr_dModel.f_IrBinder_irBinderId) (((v_unionAt mc0) mc1) mc3)), tailFacts)) else tailFacts))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 288 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_stepFacts = (fun (mc0 : (string, Vuna_dIr_dModel.t_IrBinder Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (string, (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__144, dtb__145) -> (match dtb__144 with
  | { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__146; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__147 } -> (Core.C_List__x58__x58_ (((((v_stepParams dtb__146) 0) dtb__147) mc1), ((v_stepFacts dtb__145) mc1)))
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 299 "app/Vuna/Target/Native/Params.vuna"
let rec v_flatFacts = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__148, dtb__149) -> ((B_dData_dList.v_append dtb__148) (v_flatFacts dtb__149))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 311 "app/Vuna/Target/Native/Params.vuna"
let v_mergeFact = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3) -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__150; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__151; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__152 } -> (match ((v_lookupFact dtb__150) mc0) with
  | B_dData_dMaybe.C_Maybe_Nothing -> { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__150; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__151; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__152 }
  | B_dData_dMaybe.C_Maybe_Just (dtb__153) -> ((v_mkFact dtb__150) ((v_unionRange dtb__153) { B_dData_dTuple.f_Tuple2_t2_u0 = dtb__151; B_dData_dTuple.f_Tuple2_t2_u1 = dtb__152 }))
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 308 "app/Vuna/Target/Native/Params.vuna"
let v_mergeGroup = (fun (old : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (new_ : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> ((B_dData_dList.v_map (v_mergeFact old)) new_))

# 303 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_mergeAll = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__154, dtb__155) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__156, dtb__157) -> (Core.C_List__x58__x58_ (((v_mergeGroup dtb__154) dtb__156), ((v_mergeAll dtb__155) dtb__157)))
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
)
  | Core.C_List_Nil -> Core.C_List_Nil
  | _ -> failwith "DT: impossible branch"
))

# 352 "app/Vuna/Target/Native/Params.vuna"
let rec v_countOf = (fun (mc0 : int) (mc1 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__158, dtb__159) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__158) = mc0) then (B_dData_dTuple_dOps.v_secondOf dtb__158) else ((v_countOf mc0) dtb__159))
  | Core.C_List_Nil -> 0
  | _ -> failwith "DT: impossible branch"
))

# 356 "app/Vuna/Target/Native/Params.vuna"
let[@tail_mod_cons] rec v_putCount = (fun (mc0 : int) (mc1 : int) (mc2 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__160, dtb__161) -> (if ((B_dData_dTuple_dOps.v_firstOf dtb__160) = mc0) then (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, dtb__161)) else (Core.C_List__x58__x58_ (dtb__160, (((v_putCount mc0) mc1) dtb__161))))
  | Core.C_List_Nil -> (Core.C_List__x58__x58_ ({ B_dData_dTuple.f_Tuple2_t2_u0 = mc0; B_dData_dTuple.f_Tuple2_t2_u1 = mc1 }, Core.C_List_Nil))
  | _ -> failwith "DT: impossible branch"
))

# 360 "app/Vuna/Target/Native/Params.vuna"
let v_widenLo = (fun (lo : int) (prev : int) -> (if (lo >= prev) then prev else (if (lo >= 0) then ((Vuna_dTarget_dNative_dRange.v_satSub ((Vuna_dTarget_dNative_dRange.v_satMul (0 - 2)) lo)) 1) else ((Vuna_dTarget_dNative_dRange.v_satMul 2) lo))))

# 364 "app/Vuna/Target/Native/Params.vuna"
let v_widenHi = (fun (hi : int) (prev : int) -> (if (hi <= prev) then prev else (if (hi <= 0) then ((Vuna_dTarget_dNative_dRange.v_satSub ((Vuna_dTarget_dNative_dRange.v_satMul 2) hi)) 1) else ((Vuna_dTarget_dNative_dRange.v_satMul 2) hi))))

# 339 "app/Vuna/Target/Native/Params.vuna"
let v_widenFact = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3) (mc2 : (int, int, int) B_dData_dTuple.t_Tuple3) -> (match mc2 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__162; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__163; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__164 } -> (let plo = (v_loOf mc1) in (let phi = (v_hiOf mc1) in (if (if (dtb__163 >= plo) then (dtb__164 <= phi) else false) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__162; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__163; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__164 }; B_dData_dTuple.f_Tuple2_t2_u1 = mc0 } else (let n = ((v_countOf dtb__162) mc0) in (let counts2 = (((v_putCount dtb__162) (n + 1)) mc0) in (if (n >= 1) then { B_dData_dTuple.f_Tuple2_t2_u0 = { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__162; B_dData_dTuple.f_Tuple3_t3_u1 = Vuna_dTarget_dNative_dAbi.v_nativeMinInt; B_dData_dTuple.f_Tuple3_t3_u2 = Vuna_dTarget_dNative_dAbi.v_nativeMaxInt }; B_dData_dTuple.f_Tuple2_t2_u1 = counts2 } else { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_mkFact dtb__162) { B_dData_dTuple.f_Tuple2_t2_u0 = ((v_widenLo dtb__163) plo); B_dData_dTuple.f_Tuple2_t2_u1 = ((v_widenHi dtb__164) phi) }); B_dData_dTuple.f_Tuple2_t2_u1 = counts2 }))))))
  | _ -> failwith "DT: impossible branch"
))

# 330 "app/Vuna/Target/Native/Params.vuna"
let rec v_widenParams = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc2 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc3 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__165, dtb__166) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__167, dtb__168) -> (let p = (((v_widenFact mc0) dtb__165) dtb__167) in ((((v_widenParams (B_dData_dTuple_dOps.v_secondOf p)) dtb__166) dtb__168) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), mc3))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 327 "app/Vuna/Target/Native/Params.vuna"
let v_widenGroup = (fun (counts : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (old : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (new_ : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> ((((v_widenParams counts) old) new_) Core.C_List_Nil))

# 320 "app/Vuna/Target/Native/Params.vuna"
let rec v_widenGroups = (fun (mc0 : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc2 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc3 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__169, dtb__170) -> (match mc2 with
  | Core.C_List__x58__x58_ (dtb__171, dtb__172) -> (let p = (((v_widenGroup mc0) dtb__169) dtb__171) in ((((v_widenGroups (B_dData_dTuple_dOps.v_secondOf p)) dtb__170) dtb__172) (Core.C_List__x58__x58_ ((B_dData_dTuple_dOps.v_firstOf p), mc3))))
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
)
  | _ -> { B_dData_dTuple.f_Tuple2_t2_u0 = (B_dData_dList.v_reverse mc3); B_dData_dTuple.f_Tuple2_t2_u1 = mc0 }
))

# 317 "app/Vuna/Target/Native/Params.vuna"
let v_widenAll = (fun (counts : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (old : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (new_ : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> ((((v_widenGroups counts) old) new_) Core.C_List_Nil))

# 379 "app/Vuna/Target/Native/Params.vuna"
let v_sameFact = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3) -> (match mc0 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__173; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__174; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__175 } -> (match mc1 with
  | { B_dData_dTuple.f_Tuple3_t3_u0 = dtb__176; B_dData_dTuple.f_Tuple3_t3_u1 = dtb__177; B_dData_dTuple.f_Tuple3_t3_u2 = dtb__178 } -> (if (if (dtb__173 = dtb__176) then (dtb__174 = dtb__177) else false) then (dtb__175 = dtb__178) else false)
  | _ -> failwith "DT: impossible branch"
)
  | _ -> failwith "DT: impossible branch"
))

# 373 "app/Vuna/Target/Native/Params.vuna"
let rec v_sameGroup = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__179, dtb__180) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__181, dtb__182) -> (if ((v_sameFact dtb__179) dtb__181) then ((v_sameGroup dtb__180) dtb__182) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 368 "app/Vuna/Target/Native/Params.vuna"
let rec v_sameFacts = (fun (mc0 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (mc1 : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) -> (match mc0 with
  | Core.C_List__x58__x58_ (dtb__183, dtb__184) -> (match mc1 with
  | Core.C_List__x58__x58_ (dtb__185, dtb__186) -> (if ((v_sameGroup dtb__183) dtb__185) then ((v_sameFacts dtb__184) dtb__186) else false)
  | _ -> false
)
  | Core.C_List_Nil -> (match mc1 with
  | Core.C_List_Nil -> true
  | _ -> false
)
  | _ -> failwith "DT: impossible branch"
))

# 254 "app/Vuna/Target/Native/Params.vuna"
let rec v_go = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (decls : (string, Vuna_dIr_dModel.t_IrBinder Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (facts : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (counts : (int, int) B_dData_dTuple.t_Tuple2 Core.t_List) (fuel : int) -> (let walked = ((v_walkDefs defs) (v_flatFacts facts)) in (let step = ((v_stepFacts decls) (B_dData_dTuple_dOps.v_firstOf walked)) in (let merged = ((v_mergeAll facts) step) in (if (B_dData_dTuple_dOps.v_secondOf walked) then (v_emptyGroups facts) else (if ((v_sameFacts merged) facts) then facts else (if (fuel <= 0) then (v_emptyGroups facts) else (let widened = (((v_widenAll counts) facts) merged) in (((((v_go defs) decls) (B_dData_dTuple_dOps.v_firstOf widened)) (B_dData_dTuple_dOps.v_secondOf widened)) (fuel - 1))))))))))

# 251 "app/Vuna/Target/Native/Params.vuna"
let v_solve = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) (decls : (string, Vuna_dIr_dModel.t_IrBinder Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (_ucalls : (string, Vuna_dIr_dModel.t_Ir Core.t_List) B_dData_dTuple.t_Tuple2 Core.t_List) (facts : (int, int, int) B_dData_dTuple.t_Tuple3 Core.t_List Core.t_List) (fuel : int) -> (((((v_go defs) decls) facts) Core.C_List_Nil) fuel))

# 241 "app/Vuna/Target/Native/Params.vuna"
let v_paramFactsOf = (fun (defs : Vuna_dIr_dModel.t_IrDef Core.t_List) -> (let scan = (v_scanDefs defs) in (let decls = ((B_dData_dList.v_map v_declOf) defs) in (if (B_dData_dTuple_dOps.v_secondOf scan) then ((B_dData_dList.v_map (fun (_ud : (string, Vuna_dIr_dModel.t_IrBinder Core.t_List) B_dData_dTuple.t_Tuple2) -> Core.C_List_Nil)) decls) else (((((v_solve defs) decls) (B_dData_dTuple_dOps.v_firstOf scan)) ((v_initFacts decls) (B_dData_dTuple_dOps.v_firstOf scan))) v_factRounds)))))
